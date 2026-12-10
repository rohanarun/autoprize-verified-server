namespace Autoprize

def EExecServerB64urlLenEncodeHdr (tag : UInt8) (len : Nat) : ByteArray :=
  ByteArray.mk #[tag, UInt8.ofNat (len / 256), UInt8.ofNat (len % 256)]

def EExecServerB64urlLenDecodeHdr (b : ByteArray) : Option (UInt8 × Nat) :=
  if h : 3 ≤ b.size then
    let tag := b.get! 0
    let hi := (b.get! 1).toNat
    let lo := (b.get! 2).toNat
    some (tag, hi * 256 + lo)
  else none

def Statement : Prop :=
  ∀ (tag : UInt8) (len : Nat), len < 65536 →
    EExecServerB64urlLenDecodeHdr (EExecServerB64urlLenEncodeHdr tag len) = some (tag, len)

end Autoprize
