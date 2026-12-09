namespace Autoprize

def PJwtKidJwksPin1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PJwtKidJwksPin1Eval a d = false

end Autoprize
