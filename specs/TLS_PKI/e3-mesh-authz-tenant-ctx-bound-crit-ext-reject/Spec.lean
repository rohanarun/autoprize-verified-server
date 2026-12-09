namespace Autoprize

def PTenantCtxBound4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PTenantCtxBound4ExtOk c k = true → c = true → k = true

end Autoprize
