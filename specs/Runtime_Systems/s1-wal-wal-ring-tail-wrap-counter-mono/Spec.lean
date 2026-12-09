namespace Autoprize

def PWalRingTailWrap5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalRingTailWrap5Accum base ds

end Autoprize
