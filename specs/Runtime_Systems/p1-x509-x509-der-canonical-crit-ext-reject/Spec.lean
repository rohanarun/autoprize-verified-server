namespace Autoprize

def PX509DerCanonical4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PX509DerCanonical4ExtOk c k = true → c = true → k = true

end Autoprize
