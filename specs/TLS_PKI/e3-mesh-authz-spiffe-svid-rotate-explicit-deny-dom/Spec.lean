namespace Autoprize

def PSpiffeSvidRotate1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PSpiffeSvidRotate1Eval a d = false

end Autoprize
