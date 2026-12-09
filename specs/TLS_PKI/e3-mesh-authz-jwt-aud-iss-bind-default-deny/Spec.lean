namespace Autoprize

def PJwtAudIssBind0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PJwtAudIssBind0Eval a d = true → a = true ∧ d = false

end Autoprize
