namespace Autoprize

def PEcdsaP384Lows0CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PEcdsaP384Lows0CtDiff a b = 0 ↔ a = b

end Autoprize
