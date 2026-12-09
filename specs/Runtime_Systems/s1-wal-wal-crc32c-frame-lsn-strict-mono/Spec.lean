namespace Autoprize

def PWalCrc32cFrame0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalCrc32cFrame0Append lsn r1 ∧
    PWalCrc32cFrame0Append lsn r1 < PWalCrc32cFrame0Append (PWalCrc32cFrame0Append lsn r1) r2

end Autoprize
