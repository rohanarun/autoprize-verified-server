namespace Autoprize

def PSpiffeSvidRotate7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PSpiffeSvidRotate7CorsSafe w c = true → w = true → c = false

end Autoprize
