namespace Autoprize

def PWalFsyncBarrier0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalFsyncBarrier0Append lsn r1 ∧
    PWalFsyncBarrier0Append lsn r1 < PWalFsyncBarrier0Append (PWalFsyncBarrier0Append lsn r1) r2

end Autoprize
