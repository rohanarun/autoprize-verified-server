namespace Autoprize

def PX509AkiSkiChain1Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → PX509AkiSkiChain1Eval a d = false

end Autoprize
