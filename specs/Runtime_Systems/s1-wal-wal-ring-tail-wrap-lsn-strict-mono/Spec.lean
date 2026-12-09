namespace Autoprize

def PWalRingTailWrap0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalRingTailWrap0Append lsn r1 ∧
    PWalRingTailWrap0Append lsn r1 < PWalRingTailWrap0Append (PWalRingTailWrap0Append lsn r1) r2

end Autoprize
