namespace Autoprize

def PWalReplayConverge5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalReplayConverge5Accum base ds

end Autoprize
