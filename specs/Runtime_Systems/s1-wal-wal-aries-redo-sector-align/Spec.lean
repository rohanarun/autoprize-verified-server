namespace Autoprize

def PWalAriesRedo4Align (sz : Nat) : Nat := ((sz + 8 - 1) / 8) * 8

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalAriesRedo4Align sz ∧ PWalAriesRedo4Align sz % 8 = 0

end Autoprize
