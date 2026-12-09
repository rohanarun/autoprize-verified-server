namespace Autoprize

def PRbacDefaultDeny0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PRbacDefaultDeny0Eval a d = true → a = true ∧ d = false

end Autoprize
