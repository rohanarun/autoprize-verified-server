namespace Autoprize

def PShutdownDeadline0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PShutdownDeadline0Append lsn r1 ∧
    PShutdownDeadline0Append lsn r1 < PShutdownDeadline0Append (PShutdownDeadline0Append lsn r1) r2

end Autoprize
