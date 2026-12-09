namespace Autoprize

def PSloErrorBudget4Align (sz : Nat) : Nat := ((sz + 10 - 1) / 10) * 10

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PSloErrorBudget4Align sz ∧ PSloErrorBudget4Align sz % 10 = 0

end Autoprize
