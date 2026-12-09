namespace Autoprize

def PLmsHssOts7Select (cond : Bool) (x y : Nat) : Nat :=
  (if cond then 1 else 0) * x + (if cond then 0 else 1) * y

def Statement : Prop :=
  ∀ x y : Nat, PLmsHssOts7Select true x y = x ∧ PLmsHssOts7Select false x y = y

end Autoprize
