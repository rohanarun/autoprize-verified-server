namespace Autoprize

def PPromLabelCard5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PPromLabelCard5Accum base ds

end Autoprize
