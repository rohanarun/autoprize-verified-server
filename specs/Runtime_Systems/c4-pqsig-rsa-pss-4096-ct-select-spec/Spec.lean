namespace Autoprize

def PRsaPss40967Select (cond : Bool) (x y : Nat) : Nat :=
  (if cond then 1 else 0) * x + (if cond then 0 else 1) * y

def Statement : Prop :=
  ∀ x y : Nat, PRsaPss40967Select true x y = x ∧ PRsaPss40967Select false x y = y

end Autoprize
