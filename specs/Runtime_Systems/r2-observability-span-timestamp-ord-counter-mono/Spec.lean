namespace Autoprize

def PSpanTimestampOrd5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PSpanTimestampOrd5Accum base ds

end Autoprize
