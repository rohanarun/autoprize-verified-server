namespace Autoprize

def PCookieSamesiteSec0Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, PCookieSamesiteSec0Eval a d = true → a = true ∧ d = false

end Autoprize
