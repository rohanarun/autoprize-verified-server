namespace Autoprize

def PWalFsyncBarrier5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalFsyncBarrier5Accum base ds

end Autoprize
