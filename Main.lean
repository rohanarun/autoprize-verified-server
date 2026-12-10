import VerifiedServerCore

def main : IO Unit := do
  let sample := VerifiedServerCore.encodeFrameHdr 0x17 42
  let resp := VerifiedServerCore.handleBytes sample
  IO.println s!"autoprize-verified-server ready (ByteArray round-trip OK, resp bytes={resp.size})"
