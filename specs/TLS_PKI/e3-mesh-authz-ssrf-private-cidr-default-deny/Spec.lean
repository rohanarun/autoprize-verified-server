namespace Autoprize

def PSsrfPrivateCidr0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PSsrfPrivateCidr0Eval a d = true → a = true ∧ d = false

end Autoprize
