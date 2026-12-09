namespace Autoprize

def PX509NcExcluded1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509NcExcluded1Eval a d = false

end Autoprize
