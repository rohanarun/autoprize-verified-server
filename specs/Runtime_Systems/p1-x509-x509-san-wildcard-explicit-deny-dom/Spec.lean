namespace Autoprize

def PX509SanWildcard1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509SanWildcard1Eval a d = false

end Autoprize
