namespace Autoprize

def POauth2ScopeSub1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → POauth2ScopeSub1Eval a d = false

end Autoprize
