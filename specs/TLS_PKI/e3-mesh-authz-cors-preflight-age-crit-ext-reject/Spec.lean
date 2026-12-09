namespace Autoprize

def PCorsPreflightAge4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PCorsPreflightAge4ExtOk c k = true → c = true → k = true

end Autoprize
