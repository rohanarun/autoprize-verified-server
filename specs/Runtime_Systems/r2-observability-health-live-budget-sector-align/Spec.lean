namespace Autoprize

def PHealthLiveBudget4Align (sz : Nat) : Nat := ((sz + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PHealthLiveBudget4Align sz ∧ PHealthLiveBudget4Align sz % 1 = 0

end Autoprize
