namespace Autoprize

def PSpanDagAcyclic5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PSpanDagAcyclic5Accum base ds

end Autoprize
