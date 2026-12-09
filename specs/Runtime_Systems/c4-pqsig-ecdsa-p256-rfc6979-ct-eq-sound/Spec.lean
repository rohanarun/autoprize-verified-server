namespace Autoprize

def PEcdsaP256Rfc69790CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PEcdsaP256Rfc69790CtDiff a b = 0 ↔ a = b

end Autoprize
