namespace Autoprize

def EExecTlsTls13FinishedLenEncodeHdr (tag : UInt8) (len : Nat) : ByteArray :=
  ByteArray.mk #[tag, UInt8.ofNat (len / 256), UInt8.ofNat (len % 256)]

def EExecTlsTls13FinishedLenDecodeHdr (b : ByteArray) : Option (UInt8 × Nat) :=
  if h : 3 ≤ b.size then
    let tag := b.get! 0
    let hi := (b.get! 1).toNat
    let lo := (b.get! 2).toNat
    some (tag, hi * 256 + lo)
  else none

def Statement : Prop :=
  ∀ (tag : UInt8) (len : Nat), len < 65536 →
    EExecTlsTls13FinishedLenDecodeHdr (EExecTlsTls13FinishedLenEncodeHdr tag len) = some (tag, len)

end Autoprize
