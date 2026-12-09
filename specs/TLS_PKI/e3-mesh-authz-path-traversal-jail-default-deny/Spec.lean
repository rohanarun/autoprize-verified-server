namespace Autoprize

def PPathTraversalJail0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PPathTraversalJail0Eval a d = true → a = true ∧ d = false

end Autoprize
