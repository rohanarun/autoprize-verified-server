namespace Autoprize

def PPathTraversalJail7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PPathTraversalJail7CorsSafe w c = true → w = true → c = false

end Autoprize
