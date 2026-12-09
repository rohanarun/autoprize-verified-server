namespace Autoprize

def PX509DerIntMin1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509DerIntMin1Eval a d = false

end Autoprize
