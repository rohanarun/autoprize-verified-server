namespace Autoprize

def EExecHttpHttp11StatusLinePutU24 (v : Nat) : ByteArray :=
  ByteArray.mk #[
    UInt8.ofNat ((v / 65536) % 256),
    UInt8.ofNat ((v / 256) % 256),
    UInt8.ofNat (v % 256)
  ]

def EExecHttpHttp11StatusLineGetU24 (b : ByteArray) : Option Nat :=
  if 3 ≤ b.size then
    some ((b.get! 0).toNat * 65536 + (b.get! 1).toNat * 256 + (b.get! 2).toNat)
  else none

def Statement : Prop :=
  ∀ v : Nat, v < 16777216 → EExecHttpHttp11StatusLineGetU24 (EExecHttpHttp11StatusLinePutU24 v) = some v

end Autoprize
