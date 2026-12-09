namespace Autoprize

def POauth2ScopeSub4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, POauth2ScopeSub4ExtOk c k = true → c = true → k = true

end Autoprize
