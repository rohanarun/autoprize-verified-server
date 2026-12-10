import VerifiedServerCore

open VerifiedServerCore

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

def loadWal (path : System.FilePath) : IO (ByteArray × KVStore) := do
  if ← path.pathExists then
    let bytes ← IO.FS.readBinFile path
    return (bytes, replayWal bytes)
  else
    return (ByteArray.empty, [])

def main (args : List String) : IO Unit := do
  let envPort ← IO.getEnv "PORT"
  let port : UInt32 := match args with
    | p :: _ => (p.toNat?.getD 8080).toUInt32
    | [] => ((envPort.bind String.toNat?).getD 8080).toUInt32
  let envWal ← IO.getEnv "WAL_PATH"
  let walPath : System.FilePath := match args with
    | _ :: w :: _ => w
    | _ => envWal.getD "/tmp/verified_server.wal"

  let (initLog, initStore) ← loadWal walPath
  let logRef ← IO.mkRef initLog
  let storeRef ← IO.mkRef initStore

  let listenFd ← tcpListen port
  if listenFd == 0xFFFFFFFF then
    IO.eprintln s!"Failed to bind 0.0.0.0:{port}"
    IO.Process.exit 1

  IO.println s!"autoprize-verified-server listening on http://0.0.0.0:{port} (WAL={walPath}, replayed {initStore.length} keys)"
  (← IO.getStdout).flush

  while true do
    let cfd ← tcpAccept listenFd
    if cfd == 0xFFFFFFFF then
      continue
    try
      let raw ← tcpRead cfd 16384
      if raw.size > 0 then
        let store ← storeRef.get
        match parseRawHttp raw with
        | none =>
          let resp : HttpResponse := { status := 400, reason := "Bad Request", body := "malformed HTTP/1.1 request\n" }
          tcpWrite cfd (serializeResponse resp)
        | some req =>
          let (resp, store', walEntry) := handleHttpRequest store req
          match walEntry with
          | some (kBytes, vBytes) =>
            let log ← logRef.get
            match appendWalBounded log kBytes vBytes with
            | some log' =>
              IO.FS.writeBinFile walPath log'
              fsyncPath walPath.toString
              logRef.set log'
              storeRef.set store'
              tcpWrite cfd (serializeResponse resp)
            | none =>
              let fullResp : HttpResponse := { status := 507, reason := "Insufficient Storage", body := "rejected: 512 KB demo WAL cap reached\n" }
              tcpWrite cfd (serializeResponse fullResp)
          | none =>
            tcpWrite cfd (serializeResponse resp)
    catch _ =>
      pure ()
    tcpClose cfd
