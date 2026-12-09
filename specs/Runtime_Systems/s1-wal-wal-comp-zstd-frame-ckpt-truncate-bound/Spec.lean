namespace Autoprize

def PWalCompZstdFrame2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalCompZstdFrame2SafeTrunc r s ≤ r ∧ PWalCompZstdFrame2SafeTrunc r s ≤ s

end Autoprize
