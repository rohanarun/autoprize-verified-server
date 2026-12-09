namespace Autoprize

def PWafSqliParam4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PWafSqliParam4ExtOk c k = true → c = true → k = true

end Autoprize
