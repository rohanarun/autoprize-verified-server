namespace Autoprize

def PJwtAudIssBind1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PJwtAudIssBind1Eval a d = false

end Autoprize
