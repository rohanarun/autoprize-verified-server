namespace Autoprize

def PRbacDefaultDeny1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PRbacDefaultDeny1Eval a d = false

end Autoprize
