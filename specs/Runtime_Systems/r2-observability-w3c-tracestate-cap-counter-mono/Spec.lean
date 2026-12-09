namespace Autoprize

def PW3cTracestateCap5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PW3cTracestateCap5Accum base ds

end Autoprize
