namespace Autoprize

def PCorsOriginExact1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PCorsOriginExact1Eval a d = false

end Autoprize
