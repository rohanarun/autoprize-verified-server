namespace Autoprize

def PX509NcPermitted1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509NcPermitted1Eval a d = false

end Autoprize
