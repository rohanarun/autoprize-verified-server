namespace Autoprize

def PFalcon10240CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PFalcon10240CtDiff a b = 0 ↔ a = b

end Autoprize
