namespace Autoprize

def PJwtExpNbfCheck4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PJwtExpNbfCheck4ExtOk c k = true → c = true → k = true

end Autoprize
