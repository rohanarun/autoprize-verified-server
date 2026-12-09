namespace Autoprize

def PSpiffeTrustDomain7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PSpiffeTrustDomain7CorsSafe w c = true → w = true → c = false

end Autoprize
