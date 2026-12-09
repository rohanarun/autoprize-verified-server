namespace Autoprize

def PSloErrorBudget5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PSloErrorBudget5Accum base ds

end Autoprize
