namespace Autoprize

def PX509DerBool0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PX509DerBool0Eval a d = true → a = true ∧ d = false

end Autoprize
