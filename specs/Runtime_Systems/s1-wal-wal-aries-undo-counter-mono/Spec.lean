namespace Autoprize

def PWalAriesUndo5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalAriesUndo5Accum base ds

end Autoprize
