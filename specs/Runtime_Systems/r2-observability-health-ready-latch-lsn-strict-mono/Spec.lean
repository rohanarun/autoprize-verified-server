namespace Autoprize

def PHealthReadyLatch0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PHealthReadyLatch0Append lsn r1 ∧
    PHealthReadyLatch0Append lsn r1 < PHealthReadyLatch0Append (PHealthReadyLatch0Append lsn r1) r2

end Autoprize
