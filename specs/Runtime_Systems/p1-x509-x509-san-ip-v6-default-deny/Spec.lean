namespace Autoprize

def PX509SanIpV60Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PX509SanIpV60Eval a d = true → a = true ∧ d = false

end Autoprize
