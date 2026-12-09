namespace Autoprize

def PWalLsnMono5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalLsnMono5Accum base ds

end Autoprize
