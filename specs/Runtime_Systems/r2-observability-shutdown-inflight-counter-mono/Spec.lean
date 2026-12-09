namespace Autoprize

def PShutdownInflight5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PShutdownInflight5Accum base ds

end Autoprize
