namespace Autoprize

def EExecHttpHttp2PrefaceAppendRec (log payload : ByteArray) : ByteArray :=
  let hdr := ByteArray.mk #[UInt8.ofNat ((payload.size / 256) % 256), UInt8.ofNat (payload.size % 256)]
  ByteArray.mk (log.data ++ hdr.data ++ payload.data)

def Statement : Prop :=
  ∀ (log payload : ByteArray),
    (EExecHttpHttp2PrefaceAppendRec log payload).size = log.size + 2 + payload.size ∧
    log.size < (EExecHttpHttp2PrefaceAppendRec log payload).size

end Autoprize
