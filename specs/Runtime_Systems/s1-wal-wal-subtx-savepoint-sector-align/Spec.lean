namespace Autoprize

def PWalSubtxSavepoint4Align (sz : Nat) : Nat := ((sz + 4 - 1) / 4) * 4

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalSubtxSavepoint4Align sz ∧ PWalSubtxSavepoint4Align sz % 4 = 0

end Autoprize
