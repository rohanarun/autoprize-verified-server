namespace Autoprize

def PWalFuzzyCkpt2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalFuzzyCkpt2SafeTrunc r s ≤ r ∧ PWalFuzzyCkpt2SafeTrunc r s ≤ s

end Autoprize
