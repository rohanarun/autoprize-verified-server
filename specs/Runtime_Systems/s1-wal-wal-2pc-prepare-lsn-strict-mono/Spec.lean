namespace Autoprize

def PWal2pcPrepare0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWal2pcPrepare0Append lsn r1 ∧
    PWal2pcPrepare0Append lsn r1 < PWal2pcPrepare0Append (PWal2pcPrepare0Append lsn r1) r2

end Autoprize
