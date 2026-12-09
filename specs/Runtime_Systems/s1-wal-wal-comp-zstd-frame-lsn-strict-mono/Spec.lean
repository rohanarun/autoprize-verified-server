namespace Autoprize

def PWalCompZstdFrame0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalCompZstdFrame0Append lsn r1 ∧
    PWalCompZstdFrame0Append lsn r1 < PWalCompZstdFrame0Append (PWalCompZstdFrame0Append lsn r1) r2

end Autoprize
