namespace Autoprize

def PCsrfDoubleSubmit0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PCsrfDoubleSubmit0Eval a d = true → a = true ∧ d = false

end Autoprize
