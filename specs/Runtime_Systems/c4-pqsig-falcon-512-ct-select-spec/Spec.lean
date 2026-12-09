namespace Autoprize

def PFalcon5127Select (cond : Bool) (x y : Nat) : Nat :=
  (if cond then 1 else 0) * x + (if cond then 0 else 1) * y

def Statement : Prop :=
  ∀ x y : Nat, PFalcon5127Select true x y = x ∧ PFalcon5127Select false x y = y

end Autoprize
