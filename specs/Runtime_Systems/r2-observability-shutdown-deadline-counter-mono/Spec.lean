namespace Autoprize

def PShutdownDeadline5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PShutdownDeadline5Accum base ds

end Autoprize
