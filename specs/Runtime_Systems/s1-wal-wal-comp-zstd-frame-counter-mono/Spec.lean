namespace Autoprize

def PWalCompZstdFrame5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalCompZstdFrame5Accum base ds

end Autoprize
