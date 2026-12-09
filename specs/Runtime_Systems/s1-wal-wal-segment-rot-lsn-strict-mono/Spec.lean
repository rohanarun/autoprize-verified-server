namespace Autoprize

def PWalSegmentRot0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalSegmentRot0Append lsn r1 ∧
    PWalSegmentRot0Append lsn r1 < PWalSegmentRot0Append (PWalSegmentRot0Append lsn r1) r2

end Autoprize
