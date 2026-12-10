namespace Autoprize

def EExecCryptoHmacKeyBlockPadBytes (b : ByteArray) : ByteArray :=
  let rem := b.size % 64
  let pad := if rem = 0 then 0 else 64 - rem
  ByteArray.mk (b.data ++ Array.replicate pad (0 : UInt8))

def Statement : Prop :=
  ∀ b : ByteArray,
    b.size ≤ (EExecCryptoHmacKeyBlockPadBytes b).size ∧ (EExecCryptoHmacKeyBlockPadBytes b).size % 64 = 0

end Autoprize
