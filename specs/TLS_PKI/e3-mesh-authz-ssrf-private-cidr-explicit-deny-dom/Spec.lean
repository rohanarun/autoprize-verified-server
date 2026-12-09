namespace Autoprize

def PSsrfPrivateCidr1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PSsrfPrivateCidr1Eval a d = false

end Autoprize
