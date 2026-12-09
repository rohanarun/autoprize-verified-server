namespace Autoprize

def PRbacDefaultDeny7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PRbacDefaultDeny7CorsSafe w c = true → w = true → c = false

end Autoprize
