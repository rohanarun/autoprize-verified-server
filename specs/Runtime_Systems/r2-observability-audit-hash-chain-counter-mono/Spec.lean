namespace Autoprize

def PAuditHashChain5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PAuditHashChain5Accum base ds

end Autoprize
