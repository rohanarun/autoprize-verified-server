namespace Autoprize

def PJwtAlgNoneRej4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PJwtAlgNoneRej4ExtOk c k = true → c = true → k = true

end Autoprize
