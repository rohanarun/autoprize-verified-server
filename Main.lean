import VerifiedServerCore
import Server.Crypto.Sha256
import Server.Crypto.X25519
import Server.Crypto.ChaCha20Poly1305
import Server.Crypto.Tls13
import Server.Http.Streaming
import Server.Storage.Crc32BstWal
import Server.Auth.Session

open VerifiedServerCore
open Server.Crypto.Sha256
open Server.Crypto.X25519
open Server.Crypto.ChaCha20Poly1305
open Server.Crypto.Tls13
open Server.Http.Streaming
open Server.Storage.Crc32BstWal
open Server.Auth.Session

@[extern "vs_tcp_listen"]
opaque tcpListen (port : UInt32) : IO UInt32

@[extern "vs_tcp_accept"]
opaque tcpAccept (fd : UInt32) : IO UInt32

@[extern "vs_tcp_read"]
opaque tcpRead (fd : UInt32) (maxBytes : UInt32) : IO ByteArray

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
  -- Always run verified HTTP/1.1 framing & path-confinement guards first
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
        | _, _ =>
          ({ status := 400, reason := "Bad Request", body := "invalid hex\n" }, idx, none)
      | _ =>
        ({ status := 400, reason := "Bad Request", body := "expected scalar_hex:u_hex\n" }, idx, none)
    else if req.method == "POST" && req.path == "/crypto/tls13-roundtrip" then
      let key := tls13ExpandLabel secret "key" ByteArray.empty 32
      let iv := tls13ExpandLabel secret "iv" ByteArray.empty 12
      match encryptTls13Record key iv 7 0x17 req.body.toUTF8 with
      | some wire =>
        match decryptTls13Record key iv 7 wire with
        | some (ctype, pt) =>
          ({ status := 200, reason := "OK", contentType := "text/plain; charset=utf-8",
             body := s!"ctype={ctype.toNat};wire={wire.size};pt={String.fromUTF8! pt}\n" }, idx, none)
        | none =>
          ({ status := 500, reason := "Internal Server Error", body := "decrypt failed\n" }, idx, none)
      | none =>
        ({ status := 400, reason := "Bad Request", body := "encrypt failed\n" }, idx, none)
    else if req.method == "POST" && req.path == "/http/chunked-decode" then
      match decodeChunked req.body with
      | some decoded =>
        ({ status := 200, reason := "OK", contentType := "text/plain; charset=utf-8", body := decoded ++ "\n" }, idx, none)
      | none =>
        ({ status := 400, reason := "Bad Request", body := "invalid chunked encoding\n" }, idx, none)
    else if req.method == "POST" && req.path == "/auth/issue" then
      match req.body.trimAscii.toString.splitOn ":" with
      | [uidStr, expStr] =>
        match uidStr.toNat?, expStr.toNat? with
        | some uid, some exp =>
          let tok := issueSignedToken secret uid exp
          ({ status := 200, reason := "OK", contentType := "text/plain; charset=utf-8", body := encodeTokenString tok ++ "\n" }, idx, none)
        | _, _ =>
          ({ status := 400, reason := "Bad Request", body := "expected uid:exp\n" }, idx, none)
      | _ =>
        ({ status := 400, reason := "Bad Request", body := "expected uid:exp\n" }, idx, none)
    else if req.method == "POST" && req.path == "/auth/verify" then
      match req.body.trimAscii.toString.splitOn "|" with
      | [nowStr, tokStr] =>
        match nowStr.toNat? with
        | some now =>
          match verifyTokenString secret now tokStr with
          | some uid =>
            ({ status := 200, reason := "OK", contentType := "application/json; charset=utf-8", body := s!"\{\"ok\":true,\"uid\":{uid}}\n" }, idx, none)
          | none =>
            ({ status := 401, reason := "Unauthorized", body := "invalid or expired token\n" }, idx, none)
        | none =>
          ({ status := 400, reason := "Bad Request", body := "expected now|token\n" }, idx, none)
      | _ =>
        ({ status := 400, reason := "Bad Request", body := "expected now|token\n" }, idx, none)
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
      | none =>
        ({ status := 404, reason := "Not Found", body := "not found\n" }, idx, none)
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

def main (args : List String) : IO Unit := do
  let envPort ← IO.getEnv "PORT"
  let port : UInt32 := match args with
    | p :: _ => (p.toNat?.getD 8080).toUInt32
    | [] => ((envPort.bind String.toNat?).getD 8080).toUInt32
  let envWal ← IO.getEnv "WAL_PATH"
  let walPath : System.FilePath := match args with
    | _ :: w :: _ => w
    | _ => envWal.getD "/tmp/verified_server.wal"
  let envSecret ← IO.getEnv "SESSION_SECRET"
  let secret : ByteArray := (envSecret.getD "autoprize-verified-server-dev-secret-32b").toUTF8

  let (initLog, initIdx) ← loadCrcWal walPath
  let logRef ← IO.mkRef initLog
  let idxRef ← IO.mkRef initIdx

  let listenFd ← tcpListen port
  if listenFd == 0xFFFFFFFF then
    IO.eprintln s!"Failed to bind 0.0.0.0:{port}"
    IO.Process.exit 1

  IO.println s!"autoprize-verified-server listening on http://0.0.0.0:{port} (CRC32-WAL={walPath}, keys={bstSize initIdx})"
  (← IO.getStdout).flush

  while true do
    let cfd ← tcpAccept listenFd
    if cfd == 0xFFFFFFFF then
      continue
    try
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
