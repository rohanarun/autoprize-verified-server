namespace Autoprize

def PTenantCtxBound0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PTenantCtxBound0Eval a d = true → a = true ∧ d = false

end Autoprize
