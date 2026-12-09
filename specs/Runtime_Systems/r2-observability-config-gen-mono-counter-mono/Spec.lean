namespace Autoprize

def PConfigGenMono5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PConfigGenMono5Accum base ds

end Autoprize
