namespace Autoprize

def POauth2PkceS2567CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, POauth2PkceS2567CorsSafe w c = true → w = true → c = false

end Autoprize
