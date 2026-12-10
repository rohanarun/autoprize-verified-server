namespace Autoprize

def EExecCryptoChacha20NonceXorAppendRec (log payload : ByteArray) : ByteArray :=
  let hdr := ByteArray.mk #[UInt8.ofNat ((payload.size / 256) % 256), UInt8.ofNat (payload.size % 256)]
  ByteArray.mk (log.data ++ hdr.data ++ payload.data)

def Statement : Prop :=
  ∀ (log payload : ByteArray),
    (EExecCryptoChacha20NonceXorAppendRec log payload).size = log.size + 2 + payload.size ∧
    log.size < (EExecCryptoChacha20NonceXorAppendRec log payload).size

end Autoprize
