namespace Autoprize

def PX509SanIpV67CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PX509SanIpV67CorsSafe w c = true → w = true → c = false

end Autoprize
