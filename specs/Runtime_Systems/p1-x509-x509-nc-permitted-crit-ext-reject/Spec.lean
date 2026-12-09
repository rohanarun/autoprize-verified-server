namespace Autoprize

def PX509NcPermitted4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PX509NcPermitted4ExtOk c k = true → c = true → k = true

end Autoprize
