namespace Autoprize

def PX509SanWildcard4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PX509SanWildcard4ExtOk c k = true → c = true → k = true

end Autoprize
