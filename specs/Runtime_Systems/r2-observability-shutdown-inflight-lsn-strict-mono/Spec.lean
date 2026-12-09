namespace Autoprize

def PShutdownInflight0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PShutdownInflight0Append lsn r1 ∧
    PShutdownInflight0Append lsn r1 < PShutdownInflight0Append (PShutdownInflight0Append lsn r1) r2

end Autoprize
