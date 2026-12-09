namespace Autoprize

def PWalSegmentRot4Align (sz : Nat) : Nat := ((sz + 64 - 1) / 64) * 64

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalSegmentRot4Align sz ∧ PWalSegmentRot4Align sz % 64 = 0

end Autoprize
