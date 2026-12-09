namespace Autoprize

def PWal2pcPrepare5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWal2pcPrepare5Accum base ds

end Autoprize
