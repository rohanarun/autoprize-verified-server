namespace Autoprize

def PWalEncryptIvLsn2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalEncryptIvLsn2SafeTrunc r s ≤ r ∧ PWalEncryptIvLsn2SafeTrunc r s ≤ s

end Autoprize
