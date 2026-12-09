namespace Autoprize

def PWalDirectIoAln5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalDirectIoAln5Accum base ds

end Autoprize
