namespace Autoprize

def PWalTruncateSafe5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalTruncateSafe5Accum base ds

end Autoprize
