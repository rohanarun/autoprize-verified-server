namespace Autoprize

def PMlDsa440CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PMlDsa440CtDiff a b = 0 ↔ a = b

end Autoprize
