namespace Autoprize

def PHealthReadyLatch2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PHealthReadyLatch2SafeTrunc r s ≤ r ∧ PHealthReadyLatch2SafeTrunc r s ≤ s

end Autoprize
