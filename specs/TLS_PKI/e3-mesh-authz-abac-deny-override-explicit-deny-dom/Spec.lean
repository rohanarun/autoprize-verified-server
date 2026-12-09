namespace Autoprize

def PAbacDenyOverride1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PAbacDenyOverride1Eval a d = false

end Autoprize
