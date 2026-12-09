namespace Autoprize

def PRsaPss20487Select (cond : Bool) (x y : Nat) : Nat :=
  (if cond then 1 else 0) * x + (if cond then 0 else 1) * y

def Statement : Prop :=
  ∀ x y : Nat, PRsaPss20487Select true x y = x ∧ PRsaPss20487Select false x y = y

end Autoprize
