namespace Autoprize

def EExecHttpHttp2StreamId31PutU32 (v : Nat) : ByteArray :=
  ByteArray.mk #[
    UInt8.ofNat ((v / 16777216) % 256),
    UInt8.ofNat ((v / 65536) % 256),
    UInt8.ofNat ((v / 256) % 256),
    UInt8.ofNat (v % 256)
  ]

def EExecHttpHttp2StreamId31GetU32 (b : ByteArray) : Option Nat :=
  if 4 ≤ b.size then
    some (((b.get! 0).toNat * 16777216) + ((b.get! 1).toNat * 65536) +
          ((b.get! 2).toNat * 256) + (b.get! 3).toNat)
  else none

def Statement : Prop :=
  ∀ v : Nat, v < 4294967296 →
    EExecHttpHttp2StreamId31GetU32 (EExecHttpHttp2StreamId31PutU32 v) = some v

end Autoprize
