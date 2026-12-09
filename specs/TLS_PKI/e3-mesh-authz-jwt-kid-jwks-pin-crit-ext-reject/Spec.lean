namespace Autoprize

def PJwtKidJwksPin4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PJwtKidJwksPin4ExtOk c k = true → c = true → k = true

end Autoprize
