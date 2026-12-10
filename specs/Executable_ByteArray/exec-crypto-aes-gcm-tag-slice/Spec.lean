namespace Autoprize

def EExecCryptoAesGcmTagSliceParseFrame (b : ByteArray) : Option (Nat × Nat) :=
  if 2 ≤ b.size then
    let flen := (b.get! 0).toNat * 256 + (b.get! 1).toNat
    if 2 + flen ≤ b.size ∧ flen ≤ 16 then some (2, flen) else none
  else none

def Statement : Prop :=
  ∀ (b : ByteArray) (off flen : Nat),
    EExecCryptoAesGcmTagSliceParseFrame b = some (off, flen) →
    off = 2 ∧ off + flen ≤ b.size ∧ flen ≤ 16

end Autoprize
