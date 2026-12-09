namespace Autoprize

def PWalReplSlotPin5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PWalReplSlotPin5Accum base ds

end Autoprize
