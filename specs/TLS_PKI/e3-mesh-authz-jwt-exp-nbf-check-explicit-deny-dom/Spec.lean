namespace Autoprize

def PJwtExpNbfCheck1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PJwtExpNbfCheck1Eval a d = false

end Autoprize
