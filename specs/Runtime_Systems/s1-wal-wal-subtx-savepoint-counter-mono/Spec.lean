namespace Autoprize

def PWalSubtxSavepoint5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalSubtxSavepoint5Accum base ds

end Autoprize
