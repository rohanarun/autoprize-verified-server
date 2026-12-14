import VerifiedServerCore
import Server.App.Autoprize
import Server.Crypto.Sha256
import Server.Crypto.X25519
import Server.Crypto.Ed25519
import Server.Crypto.X509Der
import Server.Crypto.ChaCha20Poly1305
import Server.Crypto.Tls13
import Server.Crypto.Tls13Handshake
import Server.Http.Streaming
import Server.Http.Http2
import Server.Net.Quic
import Server.Storage.Crc32BstWal
import Server.Auth.Session
import Server.Composition

open VerifiedServerCore
open Server.App.Autoprize
open Server.Crypto.Sha256
open Server.Crypto.X25519
open Server.Crypto.Ed25519
open Server.Crypto.X509Der
open Server.Crypto.ChaCha20Poly1305
open Server.Crypto.Tls13
open Server.Crypto.Tls13Handshake
open Server.Http.Streaming
open Server.Http.Http2
open Server.Net.Quic
open Server.Storage.Crc32BstWal
open Server.Auth.Session

@[extern "vs_tcp_listen"]
opaque tcpListen (port : UInt32) : IO UInt32

@[extern "vs_tcp_accept"]
opaque tcpAccept (fd : UInt32) : IO UInt32

@[extern "vs_tcp_read"]
opaque tcpRead (fd : UInt32) (maxBytes : UInt32) : IO ByteArray

@[extern "vs_tcp_read_tls_record"]
opaque tcpReadTlsRecord (fd : UInt32) : IO ByteArray

@[extern "vs_tcp_write"]
opaque tcpWrite (fd : UInt32) (data : ByteArray) : IO Unit

@[extern "vs_tcp_close"]
opaque tcpClose (fd : UInt32) : IO Unit

@[extern "vs_fsync_path"]
opaque fsyncPath (path : String) : IO Unit

def loadCrcWal (path : System.FilePath) : IO (ByteArray × BstIndex) := do
  if ← path.pathExists then
    let bytes ← IO.FS.readBinFile path
    return (bytes, replayCrcWal bytes)
  else
    return (ByteArray.empty, .leaf)

def appendCrcWalBounded (log key val : ByteArray) : Option ByteArray :=
  let recBytes := encodeCrcWalRecord key val
  let next := ByteArray.mk (log.data ++ recBytes.data)
  if next.size ≤ maxWalBytes then some next else none

def hexValChar (c : Char) : Option Nat :=
  if '0' ≤ c && c ≤ '9' then some (c.toNat - '0'.toNat)
  else if 'a' ≤ c && c ≤ 'f' then some (10 + c.toNat - 'a'.toNat)
  else if 'A' ≤ c && c ≤ 'F' then some (10 + c.toNat - 'A'.toNat)
  else none

def fromHex (s : String) : Option ByteArray :=
  let rec go : List Char → Array UInt8 → Option ByteArray
    | [], acc => some (ByteArray.mk acc)
    | c1 :: c2 :: rest, acc =>
      match hexValChar c1, hexValChar c2 with
      | some h, some l => go rest (acc.push (UInt8.ofNat (h * 16 + l)))
      | _, _ => none
    | [_], _ => none
  go s.trimAscii.toString.toList #[]

def handleServerRequest (secret : ByteArray) (idx : BstIndex) (req : HttpRequest) :
    HttpResponse × BstIndex × Option (ByteArray × ByteArray) :=
  match checkRequestFraming req with
  | none =>
    ({ status := 400, reason := "Bad Request", body := "rejected: illegal HTTP framing (CL+TE or conflicting Content-Length)\n" }, idx, none)
  | some _ =>
    if !isSafePath req.path then
      ({ status := 400, reason := "Bad Request", body := "rejected: unsafe path\n" }, idx, none)
    else if req.method == "POST" && req.path == "/crypto/sha256" then
      let digest := toHex (sha256 req.body.toUTF8)
      ({ status := 200, reason := "OK", contentType := "text/plain; charset=utf-8", body := digest ++ "\n" }, idx, none)
    else if req.method == "POST" && req.path == "/crypto/x25519" then
      match req.body.trimAscii.toString.splitOn ":" with
      | [kHex, uHex] =>
        match fromHex kHex, fromHex uHex with
        | some kBytes, some uBytes =>
          let shared := x25519 kBytes uBytes
          ({ status := 200, reason := "OK", contentType := "text/plain; charset=utf-8", body := toHex shared ++ "\n" }, idx, none)
        | _, _ => ({ status := 400, reason := "Bad Request", body := "invalid hex\n" }, idx, none)
      | _ => ({ status := 400, reason := "Bad Request", body := "expected scalar_hex:u_hex\n" }, idx, none)
    else if req.method == "POST" && req.path == "/crypto/ed25519-sign" then
      match req.body.trimAscii.toString.splitOn ":" with
      | [seedHex, msgHex] =>
        match fromHex seedHex, fromHex msgHex with
        | some seedBytes, some msgBytes =>
          let sig := ed25519Sign seedBytes msgBytes
          ({ status := 200, reason := "OK", contentType := "text/plain; charset=utf-8", body := toHex sig ++ "\n" }, idx, none)
        | _, _ => ({ status := 400, reason := "Bad Request", body := "invalid hex\n" }, idx, none)
      | _ => ({ status := 400, reason := "Bad Request", body := "expected seed_hex:msg_hex\n" }, idx, none)
    else if req.method == "POST" && req.path == "/crypto/tls13-roundtrip" then
      let key := tls13ExpandLabel secret "key" ByteArray.empty 32
      let iv := tls13ExpandLabel secret "iv" ByteArray.empty 12
      match encryptTls13Record key iv 7 0x17 req.body.toUTF8 with
      | some wire =>
        match decryptTls13Record key iv 7 wire with
        | some (ctype, pt) =>
          ({ status := 200, reason := "OK", contentType := "text/plain; charset=utf-8",
             body := s!"ctype={ctype.toNat};wire={wire.size};pt={String.fromUTF8! pt}\n" }, idx, none)
        | none => ({ status := 500, reason := "Internal Server Error", body := "decrypt failed\n" }, idx, none)
      | none => ({ status := 400, reason := "Bad Request", body := "encrypt failed\n" }, idx, none)
    else if req.method == "POST" && req.path == "/http/chunked-decode" then
      match decodeChunked req.body with
      | some decoded => ({ status := 200, reason := "OK", contentType := "text/plain; charset=utf-8", body := decoded ++ "\n" }, idx, none)
      | none => ({ status := 400, reason := "Bad Request", body := "invalid chunked encoding\n" }, idx, none)
    else if req.method == "POST" && req.path == "/http2/frame-roundtrip" then
      let f : Http2Frame := ⟨0x00, 0x01, 3, req.body.toUTF8⟩
      let wire := encodeFrame f
      match decodeFrame wire with
      | some (f2, _) =>
        ({ status := 200, reason := "OK", contentType := "text/plain; charset=utf-8",
           body := s!"sid={f2.streamId};len={f2.payload.size};body={String.fromUTF8! f2.payload}\n" }, idx, none)
      | none => ({ status := 500, reason := "Internal Server Error", body := "frame decode failed\n" }, idx, none)
    else if req.method == "POST" && req.path == "/quic/reassemble" then
      -- Out-of-order test: body split into two reversed chunks
      let bs := req.body.toUTF8
      let mid := bs.size / 2
      let c2 : StreamChunk := ⟨mid, ByteArray.mk (bs.data.extract mid bs.size)⟩
      let c1 : StreamChunk := ⟨0, ByteArray.mk (bs.data.extract 0 mid)⟩
      match reassembleChunks bs.size [c2, c1] with
      | some out => ({ status := 200, reason := "OK", contentType := "text/plain; charset=utf-8", body := String.fromUTF8! out ++ "\n" }, idx, none)
      | none => ({ status := 500, reason := "Internal Server Error", body := "reassemble failed\n" }, idx, none)
    else if req.method == "POST" && req.path == "/api/v1/leaderboard" then
      -- Input lines "author=score"; returns deduplicated best per author
      let pairs : List (String × Nat) := (req.body.splitOn "\n").filterMap fun line =>
        match line.trimAscii.toString.splitOn "=" with
        | [a, sc] => sc.toNat?.map (fun n => (a, n))
        | _ => none
      let dedup := bestByAuthor pairs
      let out := String.intercalate "," (dedup.map fun (a, s) => s!"{a}:{s}")
      ({ status := 200, reason := "OK", contentType := "text/plain; charset=utf-8", body := out ++ "\n" }, idx, none)
    else if req.method == "POST" && req.path == "/auth/issue" then
      match req.body.trimAscii.toString.splitOn ":" with
      | [uidStr, expStr] =>
        match uidStr.toNat?, expStr.toNat? with
        | some uid, some exp =>
          let tok := issueSignedToken secret uid exp
          ({ status := 200, reason := "OK", contentType := "text/plain; charset=utf-8", body := encodeTokenString tok ++ "\n" }, idx, none)
        | _, _ => ({ status := 400, reason := "Bad Request", body := "expected uid:exp\n" }, idx, none)
      | _ => ({ status := 400, reason := "Bad Request", body := "expected uid:exp\n" }, idx, none)
    else if req.method == "POST" && req.path == "/auth/verify" then
      match req.body.trimAscii.toString.splitOn "|" with
      | [nowStr, tokStr] =>
        match nowStr.toNat? with
        | some now =>
          match verifyTokenString secret now tokStr with
          | some uid =>
            ({ status := 200, reason := "OK", contentType := "application/json; charset=utf-8", body := s!"\{\"ok\":true,\"uid\":{uid}}\n" }, idx, none)
          | none => ({ status := 401, reason := "Unauthorized", body := "invalid or expired token\n" }, idx, none)
        | none => ({ status := 400, reason := "Bad Request", body := "expected now|token\n" }, idx, none)
      | _ => ({ status := 400, reason := "Bad Request", body := "expected now|token\n" }, idx, none)
    else if req.method == "GET" && (req.path == "/health" || req.path == "/api/health") then
      ({ status := 200, reason := "OK", contentType := "application/json; charset=utf-8", body := healthJson }, idx, none)
    else if req.method == "GET" && req.path == "/" then
      ({ status := 200, reason := "OK", contentType := "text/html; charset=utf-8", body := renderLandingHtml (bstSize idx) }, idx, none)
    else if req.path.startsWith "/kv-html/" then
      let key := (req.path.drop 9).toString
      if key.isEmpty then
        ({ status := 400, reason := "Bad Request", body := "missing key\n" }, idx, none)
      else match bstGet idx key with
      | some v =>
        let safeKey := escapeHtml key
        let safeVal := escapeHtml v
        ({ status := 200, reason := "OK", contentType := "text/html; charset=utf-8",
           body := s!"<!doctype html><html><body><h1>{safeKey}</h1><pre>{safeVal}</pre></body></html>\n" }, idx, none)
      | none => ({ status := 404, reason := "Not Found", body := "not found\n" }, idx, none)
    else if req.path.startsWith "/kv/" then
      let key := (req.path.drop 4).toString
      if key.isEmpty then
        ({ status := 400, reason := "Bad Request", body := "missing key\n" }, idx, none)
      else if key.toUTF8.size > maxKeyBytes then
        ({ status := 400, reason := "Bad Request", body := "rejected: key exceeds 128 bytes\n" }, idx, none)
      else if req.method == "GET" then
        match bstGet idx key with
        | some v => ({ status := 200, reason := "OK", body := v ++ "\n" }, idx, none)
        | none => ({ status := 404, reason := "Not Found", body := "not found\n" }, idx, none)
      else if req.method == "PUT" || req.method == "POST" then
        if req.body.toUTF8.size > maxBodyBytes then
          ({ status := 413, reason := "Payload Too Large", body := "rejected: body exceeds 4096 bytes\n" }, idx, none)
        else
          let idx' := bstInsert idx key req.body
          ({ status := 200, reason := "OK", body := "stored " ++ key ++ "\n" }, idx', some (key.toUTF8, req.body.toUTF8))
      else
        ({ status := 405, reason := "Method Not Allowed", body := "method not allowed\n" }, idx, none)
    else
      ({ status := 404, reason := "Not Found", body := "not found\n" }, idx, none)

def handleTlsConnection (secret srvEphSeed certSeed : ByteArray) (walPath : System.FilePath)
    (logRef : IO.Ref ByteArray) (idxRef : IO.Ref BstIndex) (cfd : UInt32) : IO Unit := do
  let rec0 ← tcpReadTlsRecord cfd
  if rec0.size < 9 || rec0.get! 0 != 0x16 then
    return ()
  let clientHelloMsg := ByteArray.mk (rec0.data.extract 5 rec0.size)
  match serverHandshakeFlight srvEphSeed certSeed clientHelloMsg with
  | none => return ()
  | some (flightBytes, keys) =>
    tcpWrite cfd flightBytes
    -- Read client ChangeCipherSpec (optional) and client Finished (encrypted handshake record)
    let mut gotFinished := false
    let mut attempts : Nat := 0
    while !gotFinished && attempts < 4 do
      attempts := attempts + 1
      let r ← tcpReadTlsRecord cfd
      if r.size == 0 then return ()
      if r.get! 0 == 0x14 then
        continue -- skip compatibility ChangeCipherSpec
      else if r.get! 0 == 0x17 then
        match decryptTls13Record keys.cHsKey keys.cHsIv 0 r with
        | some (0x16, _) => gotFinished := true
        | _ => return ()
      else
        return ()
    if !gotFinished then return ()
    -- Read encrypted HTTP/1.1 Application Data record (seq = 0 under cApKey)
    let appRec ← tcpReadTlsRecord cfd
    if appRec.size < 22 || appRec.get! 0 != 0x17 then return ()
    match decryptTls13Record keys.cApKey keys.cApIv 0 appRec with
    | some (0x17, rawHttp) =>
      let idx ← idxRef.get
      let respBytes :=
        match parseRawHttp rawHttp with
        | none => serializeResponse { status := 400, reason := "Bad Request", body := "malformed HTTP/1.1 request\n" }
        | some req =>
          let (resp, _, _) := handleServerRequest secret idx req
          serializeResponse resp
      match encryptTls13Record keys.sApKey keys.sApIv 0 0x17 respBytes with
      | some encResp => tcpWrite cfd encResp
      | none => pure ()
    | _ => pure ()

def main (args : List String) : IO Unit := do
  let tlsMode := match args with | "--tls" :: _ => true | _ => false
  let restArgs := if tlsMode then args.drop 1 else args
  let envPort ← IO.getEnv "PORT"
  let port : UInt32 := match restArgs with
    | p :: _ => (p.toNat?.getD 8080).toUInt32
    | [] => ((envPort.bind String.toNat?).getD 8080).toUInt32
  let envWal ← IO.getEnv "WAL_PATH"
  let walPath : System.FilePath := match restArgs with
    | _ :: w :: _ => w
    | _ => envWal.getD "/tmp/verified_server.wal"
  let envSecret ← IO.getEnv "SESSION_SECRET"
  let secret : ByteArray := (envSecret.getD "autoprize-verified-server-dev-secret-32b").toUTF8
  let srvEphSeed := sha256 "autoprize-tls13-ephemeral-seed-v1".toUTF8
  let certSeed := sha256 "autoprize-ed25519-cert-seed-v1".toUTF8

  let (initLog, initIdx) ← loadCrcWal walPath
  let logRef ← IO.mkRef initLog
  let idxRef ← IO.mkRef initIdx

  let listenFd ← tcpListen port
  if listenFd == 0xFFFFFFFF then
    IO.eprintln s!"Failed to bind 0.0.0.0:{port}"
    IO.Process.exit 1

  let proto := if tlsMode then "https (native Lean 4 TLS 1.3)" else "http"
  IO.println s!"autoprize-verified-server listening on {proto}://0.0.0.0:{port} (CRC32-WAL={walPath}, keys={bstSize initIdx})"
  (← IO.getStdout).flush

  while true do
    let cfd ← tcpAccept listenFd
    if cfd == 0xFFFFFFFF then
      continue
    try
      if tlsMode then
        handleTlsConnection secret srvEphSeed certSeed walPath logRef idxRef cfd
      else
        let raw ← tcpRead cfd 16384
        if raw.size > 0 then
          let idx ← idxRef.get
          match parseRawHttp raw with
          | none =>
            let resp : HttpResponse := { status := 400, reason := "Bad Request", body := "malformed HTTP/1.1 request\n" }
            tcpWrite cfd (serializeResponse resp)
          | some req =>
            let (resp, idx', walEntry) := handleServerRequest secret idx req
            match walEntry with
            | some (kBytes, vBytes) =>
              let log ← logRef.get
              match appendCrcWalBounded log kBytes vBytes with
              | some log' =>
                IO.FS.writeBinFile walPath log'
                fsyncPath walPath.toString
                logRef.set log'
                idxRef.set idx'
                tcpWrite cfd (serializeResponse resp)
              | none =>
                let fullResp : HttpResponse := { status := 507, reason := "Insufficient Storage", body := "rejected: 512 KB demo WAL cap reached\n" }
                tcpWrite cfd (serializeResponse fullResp)
            | none =>
              tcpWrite cfd (serializeResponse resp)
    catch _ =>
      pure ()
    tcpClose cfd
