namespace Autoprize

def PLogRingDropCnt0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PLogRingDropCnt0Append lsn r1 ∧
    PLogRingDropCnt0Append lsn r1 < PLogRingDropCnt0Append (PLogRingDropCnt0Append lsn r1) r2

end Autoprize
