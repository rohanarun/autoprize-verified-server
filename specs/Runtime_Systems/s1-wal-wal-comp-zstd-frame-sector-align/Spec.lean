namespace Autoprize

def PWalCompZstdFrame4Align (sz : Nat) : Nat := ((sz + 64 - 1) / 64) * 64

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalCompZstdFrame4Align sz ∧ PWalCompZstdFrame4Align sz % 64 = 0

end Autoprize
