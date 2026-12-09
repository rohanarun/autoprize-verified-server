namespace Autoprize

def PCookieSamesiteSec7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PCookieSamesiteSec7CorsSafe w c = true → w = true → c = false

end Autoprize
