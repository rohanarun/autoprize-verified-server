namespace Autoprize

def PCspNonceUnique1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PCspNonceUnique1Eval a d = false

end Autoprize
