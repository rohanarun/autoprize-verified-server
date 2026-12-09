namespace Autoprize

def PWalTruncateSafe2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalTruncateSafe2SafeTrunc r s ≤ r ∧ PWalTruncateSafe2SafeTrunc r s ≤ s

end Autoprize
