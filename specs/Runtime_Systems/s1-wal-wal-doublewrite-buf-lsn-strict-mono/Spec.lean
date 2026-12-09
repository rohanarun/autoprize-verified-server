namespace Autoprize

def PWalDoublewriteBuf0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalDoublewriteBuf0Append lsn r1 ∧
    PWalDoublewriteBuf0Append lsn r1 < PWalDoublewriteBuf0Append (PWalDoublewriteBuf0Append lsn r1) r2

end Autoprize
