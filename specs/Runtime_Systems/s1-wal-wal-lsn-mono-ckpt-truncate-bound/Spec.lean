namespace Autoprize

def PWalLsnMono2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalLsnMono2SafeTrunc r s ≤ r ∧ PWalLsnMono2SafeTrunc r s ≤ s

end Autoprize
