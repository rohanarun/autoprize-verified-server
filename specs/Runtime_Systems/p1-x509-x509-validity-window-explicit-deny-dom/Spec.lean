namespace Autoprize

def PX509ValidityWindow1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509ValidityWindow1Eval a d = false

end Autoprize
