namespace Autoprize

def PWalLsnMono0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalLsnMono0Append lsn r1 ∧
    PWalLsnMono0Append lsn r1 < PWalLsnMono0Append (PWalLsnMono0Append lsn r1) r2

end Autoprize
