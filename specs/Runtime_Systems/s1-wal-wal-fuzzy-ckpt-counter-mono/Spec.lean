namespace Autoprize

def PWalFuzzyCkpt5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalFuzzyCkpt5Accum base ds

end Autoprize
