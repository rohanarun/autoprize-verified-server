namespace Autoprize

def PWalEncryptIvLsn5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalEncryptIvLsn5Accum base ds

end Autoprize
