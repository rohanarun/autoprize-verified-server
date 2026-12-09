namespace Autoprize

def PTailSampleDeterm4Align (sz : Nat) : Nat := ((sz + 100 - 1) / 100) * 100

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PTailSampleDeterm4Align sz ∧ PTailSampleDeterm4Align sz % 100 = 0

end Autoprize
