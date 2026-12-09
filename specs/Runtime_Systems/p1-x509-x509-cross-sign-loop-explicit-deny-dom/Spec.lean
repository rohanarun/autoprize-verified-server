namespace Autoprize

def PX509CrossSignLoop1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509CrossSignLoop1Eval a d = false

end Autoprize
