namespace Autoprize

def PHealthLiveBudget2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PHealthLiveBudget2SafeTrunc r s ≤ r ∧ PHealthLiveBudget2SafeTrunc r s ≤ s

end Autoprize
