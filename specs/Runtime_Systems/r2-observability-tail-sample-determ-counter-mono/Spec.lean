namespace Autoprize

def PTailSampleDeterm5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PTailSampleDeterm5Accum base ds

end Autoprize
