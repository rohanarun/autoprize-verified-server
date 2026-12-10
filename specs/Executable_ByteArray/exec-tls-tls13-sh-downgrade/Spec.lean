namespace Autoprize

def EExecTlsTls13ShDowngradePadBytes (b : ByteArray) : ByteArray :=
  let rem := b.size % 32
  let pad := if rem = 0 then 0 else 32 - rem
  ByteArray.mk (b.data ++ Array.replicate pad (0 : UInt8))

def Statement : Prop :=
  ∀ b : ByteArray,
    b.size ≤ (EExecTlsTls13ShDowngradePadBytes b).size ∧ (EExecTlsTls13ShDowngradePadBytes b).size % 32 = 0

end Autoprize
