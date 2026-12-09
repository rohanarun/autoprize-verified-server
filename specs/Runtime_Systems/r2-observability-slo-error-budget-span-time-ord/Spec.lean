namespace Autoprize

def PSloErrorBudget8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PSloErrorBudget8Finish s e ∧ PSloErrorBudget8Finish s e - s + s = PSloErrorBudget8Finish s e

end Autoprize
