namespace Autoprize

def PWalLsnMono4Align (sz : Nat) : Nat := ((sz + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalLsnMono4Align sz ∧ PWalLsnMono4Align sz % 1 = 0

end Autoprize
