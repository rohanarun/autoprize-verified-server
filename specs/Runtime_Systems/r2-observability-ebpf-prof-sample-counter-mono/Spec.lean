namespace Autoprize

def PEbpfProfSample5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PEbpfProfSample5Accum base ds

end Autoprize
