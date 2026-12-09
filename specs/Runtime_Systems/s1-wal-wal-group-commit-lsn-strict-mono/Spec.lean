namespace Autoprize

def PWalGroupCommit0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalGroupCommit0Append lsn r1 ∧
    PWalGroupCommit0Append lsn r1 < PWalGroupCommit0Append (PWalGroupCommit0Append lsn r1) r2

end Autoprize
