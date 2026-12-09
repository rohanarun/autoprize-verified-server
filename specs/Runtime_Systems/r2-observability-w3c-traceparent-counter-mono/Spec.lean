namespace Autoprize

def PW3cTraceparent5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PW3cTraceparent5Accum base ds

end Autoprize
