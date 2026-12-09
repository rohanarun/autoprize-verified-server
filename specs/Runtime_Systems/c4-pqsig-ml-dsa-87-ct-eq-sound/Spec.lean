namespace Autoprize

def PMlDsa870CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PMlDsa870CtDiff a b = 0 ↔ a = b

end Autoprize
