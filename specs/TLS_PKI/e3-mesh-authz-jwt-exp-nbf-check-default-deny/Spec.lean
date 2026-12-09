namespace Autoprize

def PJwtExpNbfCheck0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PJwtExpNbfCheck0Eval a d = true → a = true ∧ d = false

end Autoprize
