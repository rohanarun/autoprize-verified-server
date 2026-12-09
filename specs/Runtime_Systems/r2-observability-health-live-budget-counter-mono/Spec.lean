namespace Autoprize

def PHealthLiveBudget5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PHealthLiveBudget5Accum base ds

end Autoprize
