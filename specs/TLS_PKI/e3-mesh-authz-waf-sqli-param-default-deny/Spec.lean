namespace Autoprize

def PWafSqliParam0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PWafSqliParam0Eval a d = true → a = true ∧ d = false

end Autoprize
