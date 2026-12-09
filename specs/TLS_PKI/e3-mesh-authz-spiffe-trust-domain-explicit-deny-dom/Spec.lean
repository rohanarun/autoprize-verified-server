namespace Autoprize

def PSpiffeTrustDomain1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PSpiffeTrustDomain1Eval a d = false

end Autoprize
