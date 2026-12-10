namespace Autoprize

def EExecTlsDerLenShortPadBytes (b : ByteArray) : ByteArray :=
  let rem := b.size % 127
  let pad := if rem = 0 then 0 else 127 - rem
  ByteArray.mk (b.data ++ Array.replicate pad (0 : UInt8))

def Statement : Prop :=
  ∀ b : ByteArray,
    b.size ≤ (EExecTlsDerLenShortPadBytes b).size ∧ (EExecTlsDerLenShortPadBytes b).size % 127 = 0

end Autoprize
