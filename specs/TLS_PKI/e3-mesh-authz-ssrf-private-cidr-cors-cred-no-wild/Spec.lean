namespace Autoprize

def PSsrfPrivateCidr7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PSsrfPrivateCidr7CorsSafe w c = true → w = true → c = false

end Autoprize
