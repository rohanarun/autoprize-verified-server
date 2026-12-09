namespace Autoprize

def PWalAriesUndo0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalAriesUndo0Append lsn r1 ∧
    PWalAriesUndo0Append lsn r1 < PWalAriesUndo0Append (PWalAriesUndo0Append lsn r1) r2

end Autoprize
