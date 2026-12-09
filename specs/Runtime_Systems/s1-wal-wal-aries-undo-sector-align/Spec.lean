namespace Autoprize

def PWalAriesUndo4Align (sz : Nat) : Nat := ((sz + 8 - 1) / 8) * 8

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalAriesUndo4Align sz ∧ PWalAriesUndo4Align sz % 8 = 0

end Autoprize
