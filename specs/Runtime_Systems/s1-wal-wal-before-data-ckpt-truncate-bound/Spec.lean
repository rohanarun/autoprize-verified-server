namespace Autoprize

def PWalBeforeData2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalBeforeData2SafeTrunc r s ≤ r ∧ PWalBeforeData2SafeTrunc r s ≤ s

end Autoprize
