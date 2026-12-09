namespace Autoprize

def PX509SanIpV47CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PX509SanIpV47CorsSafe w c = true → w = true → c = false

end Autoprize
