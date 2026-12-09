namespace Autoprize

def PWalAriesRedo2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalAriesRedo2SafeTrunc r s ≤ r ∧ PWalAriesRedo2SafeTrunc r s ≤ s

end Autoprize
