namespace Autoprize

def PJwtAudIssBind4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PJwtAudIssBind4ExtOk c k = true → c = true → k = true

end Autoprize
