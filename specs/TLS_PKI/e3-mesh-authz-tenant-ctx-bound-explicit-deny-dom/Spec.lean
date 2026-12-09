namespace Autoprize

def PTenantCtxBound1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PTenantCtxBound1Eval a d = false

end Autoprize
