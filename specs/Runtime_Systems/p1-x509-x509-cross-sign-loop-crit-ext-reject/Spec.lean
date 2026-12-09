namespace Autoprize

def PX509CrossSignLoop4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PX509CrossSignLoop4ExtOk c k = true → c = true → k = true

end Autoprize
