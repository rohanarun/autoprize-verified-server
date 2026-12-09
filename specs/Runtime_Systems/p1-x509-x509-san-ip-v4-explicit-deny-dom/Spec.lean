namespace Autoprize

def PX509SanIpV41Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509SanIpV41Eval a d = false

end Autoprize
