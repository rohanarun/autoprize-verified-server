namespace Autoprize

def PAlertDedupWin5Accum (base : Nat) (ds : List Nat) : Nat := ds.foldl (· + ·) base

def Statement : Prop :=
  ∀ ds : List Nat, ∀ base : Nat, base ≤ PAlertDedupWin5Accum base ds

end Autoprize
