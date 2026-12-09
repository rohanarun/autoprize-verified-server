namespace Autoprize

def PCookieSamesiteSec1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PCookieSamesiteSec1Eval a d = false

end Autoprize
