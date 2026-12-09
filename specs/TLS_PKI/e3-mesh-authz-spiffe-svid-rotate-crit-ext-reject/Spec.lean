namespace Autoprize

def PSpiffeSvidRotate4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PSpiffeSvidRotate4ExtOk c k = true → c = true → k = true

end Autoprize
