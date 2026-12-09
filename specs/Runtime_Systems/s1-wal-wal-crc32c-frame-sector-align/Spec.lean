namespace Autoprize

def PWalCrc32cFrame4Align (sz : Nat) : Nat := ((sz + 64 - 1) / 64) * 64

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalCrc32cFrame4Align sz ∧ PWalCrc32cFrame4Align sz % 64 = 0

end Autoprize
