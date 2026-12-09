namespace Autoprize

def PWalCrc32cFrame5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalCrc32cFrame5Accum base ds

end Autoprize
