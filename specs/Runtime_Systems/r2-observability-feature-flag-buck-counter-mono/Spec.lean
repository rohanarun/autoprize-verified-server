namespace Autoprize

def PFeatureFlagBuck5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PFeatureFlagBuck5Accum base ds

end Autoprize
