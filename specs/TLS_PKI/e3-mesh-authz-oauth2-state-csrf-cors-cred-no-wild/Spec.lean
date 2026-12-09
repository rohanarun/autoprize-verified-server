namespace Autoprize

def POauth2StateCsrf7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, POauth2StateCsrf7CorsSafe w c = true → w = true → c = false

end Autoprize
