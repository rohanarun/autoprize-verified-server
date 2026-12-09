namespace Autoprize

def PWalFsyncBarrier2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalFsyncBarrier2SafeTrunc r s ≤ r ∧ PWalFsyncBarrier2SafeTrunc r s ≤ s

end Autoprize
