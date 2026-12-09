namespace Autoprize

def PAbacDenyOverride4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PAbacDenyOverride4ExtOk c k = true → c = true → k = true

end Autoprize
