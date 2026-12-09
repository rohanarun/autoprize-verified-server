namespace Autoprize

def PWalNvmeAtomic2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalNvmeAtomic2SafeTrunc r s ≤ r ∧ PWalNvmeAtomic2SafeTrunc r s ≤ s

end Autoprize
