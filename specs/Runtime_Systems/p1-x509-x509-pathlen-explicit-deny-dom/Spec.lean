namespace Autoprize

def PX509Pathlen1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509Pathlen1Eval a d = false

end Autoprize
