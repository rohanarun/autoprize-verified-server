namespace Autoprize

def PX509DerIntMin0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PX509DerIntMin0Eval a d = true → a = true ∧ d = false

end Autoprize
