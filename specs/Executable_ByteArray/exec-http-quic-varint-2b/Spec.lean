namespace Autoprize

def EExecHttpQuicVarint2bPadBytes (b : ByteArray) : ByteArray :=
  let rem := b.size % 128
  let pad := if rem = 0 then 0 else 128 - rem
  ByteArray.mk (b.data ++ Array.replicate pad (0 : UInt8))

def Statement : Prop :=
  ∀ b : ByteArray,
    b.size ≤ (EExecHttpQuicVarint2bPadBytes b).size ∧ (EExecHttpQuicVarint2bPadBytes b).size % 128 = 0

end Autoprize
