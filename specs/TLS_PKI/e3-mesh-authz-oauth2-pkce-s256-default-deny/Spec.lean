namespace Autoprize

def POauth2PkceS2560Eval (allowMatched denyMatched : Bool) : Bool :=
  allowMatched && !denyMatched

def Statement : Prop :=
  ∀ a d : Bool, POauth2PkceS2560Eval a d = true → a = true ∧ d = false

end Autoprize
