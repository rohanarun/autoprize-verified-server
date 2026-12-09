namespace Autoprize

def PFalcon10247Select (cond : Bool) (x y : Nat) : Nat :=
  (if cond then 1 else 0) * x + (if cond then 0 else 1) * y

def Statement : Prop :=
  ∀ x y : Nat, PFalcon10247Select true x y = x ∧ PFalcon10247Select false x y = y

end Autoprize
