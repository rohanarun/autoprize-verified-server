namespace Autoprize

def PLogRingDropCnt5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PLogRingDropCnt5Accum base ds

end Autoprize
