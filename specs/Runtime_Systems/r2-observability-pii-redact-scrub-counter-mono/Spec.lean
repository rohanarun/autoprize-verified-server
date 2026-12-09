namespace Autoprize

def PPiiRedactScrub5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PPiiRedactScrub5Accum base ds

end Autoprize
