namespace Autoprize

def PWalTruncateSafe0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalTruncateSafe0Append lsn r1 ∧
    PWalTruncateSafe0Append lsn r1 < PWalTruncateSafe0Append (PWalTruncateSafe0Append lsn r1) r2

end Autoprize
