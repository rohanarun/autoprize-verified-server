namespace Autoprize

def PX509KeyusageSig1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509KeyusageSig1Eval a d = false

end Autoprize
