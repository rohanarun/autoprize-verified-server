namespace Autoprize

def PCsrfDoubleSubmit1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PCsrfDoubleSubmit1Eval a d = false

end Autoprize
