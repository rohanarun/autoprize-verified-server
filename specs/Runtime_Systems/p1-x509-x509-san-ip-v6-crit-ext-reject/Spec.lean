namespace Autoprize

def PX509SanIpV64ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PX509SanIpV64ExtOk c k = true → c = true → k = true

end Autoprize
