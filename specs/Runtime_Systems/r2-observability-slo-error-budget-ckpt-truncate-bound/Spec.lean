namespace Autoprize

def PSloErrorBudget2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PSloErrorBudget2SafeTrunc r s ≤ r ∧ PSloErrorBudget2SafeTrunc r s ≤ s

end Autoprize
