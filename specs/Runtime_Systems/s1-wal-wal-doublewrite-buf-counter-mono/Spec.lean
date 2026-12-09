namespace Autoprize

def PWalDoublewriteBuf5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalDoublewriteBuf5Accum base ds

end Autoprize
