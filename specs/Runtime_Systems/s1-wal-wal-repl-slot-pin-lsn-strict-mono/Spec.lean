namespace Autoprize

def PWalReplSlotPin0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalReplSlotPin0Append lsn r1 ∧
    PWalReplSlotPin0Append lsn r1 < PWalReplSlotPin0Append (PWalReplSlotPin0Append lsn r1) r2

end Autoprize
