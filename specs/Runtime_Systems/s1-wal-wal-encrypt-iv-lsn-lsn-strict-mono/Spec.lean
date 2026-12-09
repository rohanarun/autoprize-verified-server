namespace Autoprize

def PWalEncryptIvLsn0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalEncryptIvLsn0Append lsn r1 ∧
    PWalEncryptIvLsn0Append lsn r1 < PWalEncryptIvLsn0Append (PWalEncryptIvLsn0Append lsn r1) r2

end Autoprize
