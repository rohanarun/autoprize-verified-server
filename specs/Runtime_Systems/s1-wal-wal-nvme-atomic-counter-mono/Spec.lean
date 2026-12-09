namespace Autoprize

def PWalNvmeAtomic5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalNvmeAtomic5Accum base ds

end Autoprize
