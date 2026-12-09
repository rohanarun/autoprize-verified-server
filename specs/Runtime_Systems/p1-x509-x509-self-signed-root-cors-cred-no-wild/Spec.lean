namespace Autoprize

def PX509SelfSignedRoot7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PX509SelfSignedRoot7CorsSafe w c = true → w = true → c = false

end Autoprize
