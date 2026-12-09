namespace Autoprize

def PCspNonceUnique0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PCspNonceUnique0Eval a d = true → a = true ∧ d = false

end Autoprize
