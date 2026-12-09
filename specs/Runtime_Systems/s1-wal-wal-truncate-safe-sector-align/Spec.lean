namespace Autoprize

def PWalTruncateSafe4Align (sz : Nat) : Nat := ((sz + 16 - 1) / 16) * 16

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalTruncateSafe4Align sz ∧ PWalTruncateSafe4Align sz % 16 = 0

end Autoprize
