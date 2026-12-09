namespace Autoprize

def PCspNonceUnique7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PCspNonceUnique7CorsSafe w c = true → w = true → c = false

end Autoprize
