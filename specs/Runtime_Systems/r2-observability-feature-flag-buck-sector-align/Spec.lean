namespace Autoprize

def PFeatureFlagBuck4Align (sz : Nat) : Nat := ((sz + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PFeatureFlagBuck4Align sz ∧ PFeatureFlagBuck4Align sz % 1 = 0

end Autoprize
