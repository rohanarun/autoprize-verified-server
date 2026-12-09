namespace Autoprize

def PX509CaFlag7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PX509CaFlag7CorsSafe w c = true → w = true → c = false

end Autoprize
