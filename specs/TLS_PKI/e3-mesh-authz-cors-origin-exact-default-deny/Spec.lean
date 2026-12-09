namespace Autoprize

def PCorsOriginExact0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PCorsOriginExact0Eval a d = true → a = true ∧ d = false

end Autoprize
