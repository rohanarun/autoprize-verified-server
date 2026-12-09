namespace Autoprize

def PX509EkuClient1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509EkuClient1Eval a d = false

end Autoprize
