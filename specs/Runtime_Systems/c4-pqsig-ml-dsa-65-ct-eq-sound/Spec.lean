namespace Autoprize

def PMlDsa650CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PMlDsa650CtDiff a b = 0 ↔ a = b

end Autoprize
