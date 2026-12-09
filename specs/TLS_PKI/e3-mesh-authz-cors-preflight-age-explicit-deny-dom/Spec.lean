namespace Autoprize

def PCorsPreflightAge1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PCorsPreflightAge1Eval a d = false

end Autoprize
