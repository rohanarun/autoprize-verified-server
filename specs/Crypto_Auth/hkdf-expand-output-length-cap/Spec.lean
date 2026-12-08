namespace Autoprize

def hkdfBlocks (hashLen L : Nat) : Nat :=
  (L + hashLen - 1) / hashLen

def Statement : Prop :=
  ∀ hashLen L : Nat,
    0 < hashLen →
    L ≤ 255 * hashLen →
    hkdfBlocks hashLen L ≤ 255 ∧
    L ≤ hkdfBlocks hashLen L * hashLen

end Autoprize