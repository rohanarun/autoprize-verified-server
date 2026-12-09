namespace Autoprize

def PWalAriesUndo2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalAriesUndo2SafeTrunc r s ≤ r ∧ PWalAriesUndo2SafeTrunc r s ≤ s

end Autoprize
