namespace Autoprize

def PX509KeyusageCert1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509KeyusageCert1Eval a d = false

end Autoprize
