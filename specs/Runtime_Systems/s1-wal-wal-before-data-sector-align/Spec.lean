namespace Autoprize

def PWalBeforeData4Align (sz : Nat) : Nat := ((sz + 8 - 1) / 8) * 8

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalBeforeData4Align sz ∧ PWalBeforeData4Align sz % 8 = 0

end Autoprize
