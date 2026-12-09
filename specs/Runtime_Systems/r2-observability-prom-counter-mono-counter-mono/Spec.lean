namespace Autoprize

def PPromCounterMono5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PPromCounterMono5Accum base ds

end Autoprize
