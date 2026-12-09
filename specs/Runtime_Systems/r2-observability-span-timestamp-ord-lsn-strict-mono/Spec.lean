namespace Autoprize

def PSpanTimestampOrd0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PSpanTimestampOrd0Append lsn r1 ∧
    PSpanTimestampOrd0Append lsn r1 < PSpanTimestampOrd0Append (PSpanTimestampOrd0Append lsn r1) r2

end Autoprize
