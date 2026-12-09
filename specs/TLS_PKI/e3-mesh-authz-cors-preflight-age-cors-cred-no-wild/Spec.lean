namespace Autoprize

def PCorsPreflightAge7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PCorsPreflightAge7CorsSafe w c = true → w = true → c = false

end Autoprize
