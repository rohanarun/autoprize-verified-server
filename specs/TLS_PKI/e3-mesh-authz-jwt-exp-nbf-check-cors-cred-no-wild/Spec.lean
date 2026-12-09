namespace Autoprize

def PJwtExpNbfCheck7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PJwtExpNbfCheck7CorsSafe w c = true → w = true → c = false

end Autoprize
