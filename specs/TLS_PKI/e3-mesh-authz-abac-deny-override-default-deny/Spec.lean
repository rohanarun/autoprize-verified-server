namespace Autoprize

def PAbacDenyOverride0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PAbacDenyOverride0Eval a d = true → a = true ∧ d = false

end Autoprize
