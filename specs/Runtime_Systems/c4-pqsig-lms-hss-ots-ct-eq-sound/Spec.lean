namespace Autoprize

def PLmsHssOts0CtDiff (a b : Nat) : Nat := a ^^^ b

def Statement : Prop :=
  ∀ a b : Nat, PLmsHssOts0CtDiff a b = 0 ↔ a = b

end Autoprize
