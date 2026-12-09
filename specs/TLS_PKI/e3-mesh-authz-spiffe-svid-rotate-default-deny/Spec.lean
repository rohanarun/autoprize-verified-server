namespace Autoprize

def PSpiffeSvidRotate0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PSpiffeSvidRotate0Eval a d = true → a = true ∧ d = false

end Autoprize
