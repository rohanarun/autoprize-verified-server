namespace Autoprize

def POauth2ScopeSub0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, POauth2ScopeSub0Eval a d = true → a = true ∧ d = false

end Autoprize
