namespace Autoprize

def PMlDsa877Select (cond : Bool) (x y : Nat) : Nat :=
  (if cond then 1 else 0) * x + (if cond then 0 else 1) * y

def Statement : Prop :=
  ∀ x y : Nat, PMlDsa877Select true x y = x ∧ PMlDsa877Select false x y = y

end Autoprize
