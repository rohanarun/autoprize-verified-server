namespace Autoprize

def PCorsOriginExact4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PCorsOriginExact4ExtOk c k = true → c = true → k = true

end Autoprize
