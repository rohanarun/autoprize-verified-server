namespace Autoprize

def PEd25519Zip2157Select (cond : Bool) (x y : Nat) : Nat :=
  (if cond then 1 else 0) * x + (if cond then 0 else 1) * y

def Statement : Prop :=
  ∀ x y : Nat, PEd25519Zip2157Select true x y = x ∧ PEd25519Zip2157Select false x y = y

end Autoprize
