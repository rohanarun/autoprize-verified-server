namespace Autoprize

def EExecHttpHttp11ChunkHexPadBytes (b : ByteArray) : ByteArray :=
  let rem := b.size % 16
  let pad := if rem = 0 then 0 else 16 - rem
  ByteArray.mk (b.data ++ Array.replicate pad (0 : UInt8))

def Statement : Prop :=
  ∀ b : ByteArray,
    b.size ≤ (EExecHttpHttp11ChunkHexPadBytes b).size ∧ (EExecHttpHttp11ChunkHexPadBytes b).size % 16 = 0

end Autoprize
