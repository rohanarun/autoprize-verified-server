namespace Autoprize

def zeroIkm (hashLen : Nat) : List UInt8 :=
  List.replicate hashLen 0

def Statement : Prop :=
  ∀ (hashLen : Nat) (s : List UInt8),
    (zeroIkm hashLen).length = hashLen ∧
    (∀ b ∈ zeroIkm hashLen, b = 0) ∧
    ((∃ b ∈ s, b ≠ 0) → s ≠ zeroIkm hashLen)

end Autoprize