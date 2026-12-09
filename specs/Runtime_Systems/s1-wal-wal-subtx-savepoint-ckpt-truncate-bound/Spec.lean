namespace Autoprize

def PWalSubtxSavepoint2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalSubtxSavepoint2SafeTrunc r s ≤ r ∧ PWalSubtxSavepoint2SafeTrunc r s ≤ s

end Autoprize
