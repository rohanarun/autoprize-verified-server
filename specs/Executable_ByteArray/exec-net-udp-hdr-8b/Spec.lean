namespace Autoprize

def EExecNetUdpHdr8bPadBytes (b : ByteArray) : ByteArray :=
  let rem := b.size % 8
  let pad := if rem = 0 then 0 else 8 - rem
  ByteArray.mk (b.data ++ Array.replicate pad (0 : UInt8))

def Statement : Prop :=
  ∀ b : ByteArray,
    b.size ≤ (EExecNetUdpHdr8bPadBytes b).size ∧ (EExecNetUdpHdr8bPadBytes b).size % 8 = 0

end Autoprize
