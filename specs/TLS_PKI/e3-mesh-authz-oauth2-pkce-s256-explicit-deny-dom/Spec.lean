namespace Autoprize

def POauth2PkceS2561Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, d = true → POauth2PkceS2561Eval a d = false

end Autoprize
