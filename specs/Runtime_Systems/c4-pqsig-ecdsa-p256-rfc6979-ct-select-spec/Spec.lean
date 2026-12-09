namespace Autoprize

def PEcdsaP256Rfc69797Select (cond : Bool) (x y : Nat) : Nat :=
  (if cond then 1 else 0) * x + (if cond then 0 else 1) * y

def Statement : Prop :=
  ∀ x y : Nat, PEcdsaP256Rfc69797Select true x y = x ∧ PEcdsaP256Rfc69797Select false x y = y

end Autoprize
