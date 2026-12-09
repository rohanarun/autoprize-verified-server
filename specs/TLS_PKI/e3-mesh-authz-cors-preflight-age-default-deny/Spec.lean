namespace Autoprize

def PCorsPreflightAge0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PCorsPreflightAge0Eval a d = true → a = true ∧ d = false

end Autoprize
