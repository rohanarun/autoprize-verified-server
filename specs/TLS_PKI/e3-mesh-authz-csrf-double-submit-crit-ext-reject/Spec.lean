namespace Autoprize

def PCsrfDoubleSubmit4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PCsrfDoubleSubmit4ExtOk c k = true → c = true → k = true

end Autoprize
