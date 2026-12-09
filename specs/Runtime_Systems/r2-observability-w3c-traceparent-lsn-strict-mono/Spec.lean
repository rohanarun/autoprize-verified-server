namespace Autoprize

def PW3cTraceparent0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PW3cTraceparent0Append lsn r1 ∧
    PW3cTraceparent0Append lsn r1 < PW3cTraceparent0Append (PW3cTraceparent0Append lsn r1) r2

end Autoprize
