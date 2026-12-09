namespace Autoprize

def POauth2StateCsrf1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → POauth2StateCsrf1Eval a d = false

end Autoprize
