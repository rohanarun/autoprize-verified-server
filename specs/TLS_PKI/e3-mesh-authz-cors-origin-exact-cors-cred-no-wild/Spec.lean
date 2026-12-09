namespace Autoprize

def PCorsOriginExact7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PCorsOriginExact7CorsSafe w c = true → w = true → c = false

end Autoprize
