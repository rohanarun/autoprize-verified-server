namespace Autoprize

def PCookieSamesiteSec4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PCookieSamesiteSec4ExtOk c k = true → c = true → k = true

end Autoprize
