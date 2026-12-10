namespace Autoprize

def EExecServerXffTrustHopAppendRec (log payload : ByteArray) : ByteArray :=
  let hdr := ByteArray.mk #[UInt8.ofNat ((payload.size / 256) % 256), UInt8.ofNat (payload.size % 256)]
  ByteArray.mk (log.data ++ hdr.data ++ payload.data)

def Statement : Prop :=
  ∀ (log payload : ByteArray),
    (EExecServerXffTrustHopAppendRec log payload).size = log.size + 2 + payload.size ∧
    log.size < (EExecServerXffTrustHopAppendRec log payload).size

end Autoprize
