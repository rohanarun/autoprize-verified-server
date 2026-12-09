namespace Autoprize

def PWalDirectIoAln0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalDirectIoAln0Append lsn r1 ∧
    PWalDirectIoAln0Append lsn r1 < PWalDirectIoAln0Append (PWalDirectIoAln0Append lsn r1) r2

end Autoprize
