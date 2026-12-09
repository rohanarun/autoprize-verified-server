namespace Autoprize

def PX509CaFlag4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PX509CaFlag4ExtOk c k = true → c = true → k = true

end Autoprize
