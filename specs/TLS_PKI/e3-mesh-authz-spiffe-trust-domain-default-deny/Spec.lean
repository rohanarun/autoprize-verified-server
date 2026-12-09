namespace Autoprize

def PSpiffeTrustDomain0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PSpiffeTrustDomain0Eval a d = true → a = true ∧ d = false

end Autoprize
