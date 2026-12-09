namespace Autoprize

def PHealthReadyLatch5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PHealthReadyLatch5Accum base ds

end Autoprize
