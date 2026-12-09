namespace Autoprize

def PX509SelfSignedRoot1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509SelfSignedRoot1Eval a d = false

end Autoprize
