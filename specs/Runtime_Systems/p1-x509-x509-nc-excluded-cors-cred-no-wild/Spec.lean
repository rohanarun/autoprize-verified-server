namespace Autoprize

def PX509NcExcluded7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PX509NcExcluded7CorsSafe w c = true → w = true → c = false

end Autoprize
