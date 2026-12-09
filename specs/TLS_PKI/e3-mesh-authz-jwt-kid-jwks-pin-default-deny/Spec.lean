namespace Autoprize

def PJwtKidJwksPin0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PJwtKidJwksPin0Eval a d = true → a = true ∧ d = false

end Autoprize
