namespace Autoprize

def PTenantCtxBound7CorsSafe (isWildcard withCreds : Bool) : Bool :=
  !(isWildcard && withCreds)

def Statement : Prop :=
  ∀ w c : Bool, PTenantCtxBound7CorsSafe w c = true → w = true → c = false

end Autoprize
