namespace Autoprize

def PWalSegmentRot5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalSegmentRot5Accum base ds

end Autoprize
