namespace Autoprize

def PPathTraversalJail4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PPathTraversalJail4ExtOk c k = true → c = true → k = true

end Autoprize
