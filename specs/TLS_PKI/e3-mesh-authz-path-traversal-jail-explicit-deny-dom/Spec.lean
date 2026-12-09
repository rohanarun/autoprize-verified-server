namespace Autoprize

def PPathTraversalJail1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PPathTraversalJail1Eval a d = false

end Autoprize
