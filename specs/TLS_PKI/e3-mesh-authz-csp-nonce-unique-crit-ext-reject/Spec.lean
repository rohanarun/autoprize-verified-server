namespace Autoprize

def PCspNonceUnique4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PCspNonceUnique4ExtOk c k = true → c = true → k = true

end Autoprize
