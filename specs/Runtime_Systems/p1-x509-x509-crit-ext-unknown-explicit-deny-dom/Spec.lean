namespace Autoprize

def PX509CritExtUnknown1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509CritExtUnknown1Eval a d = false

end Autoprize
