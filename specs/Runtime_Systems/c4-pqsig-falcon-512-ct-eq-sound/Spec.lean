namespace Autoprize

def PFalcon5120CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PFalcon5120CtDiff a b = 0 ↔ a = b

end Autoprize
