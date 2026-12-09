namespace Autoprize

def PJwtAlgNoneRej0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PJwtAlgNoneRej0Eval a d = true → a = true ∧ d = false

end Autoprize
