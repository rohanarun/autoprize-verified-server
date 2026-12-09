namespace Autoprize

def PSpiffeTrustDomain4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PSpiffeTrustDomain4ExtOk c k = true → c = true → k = true

end Autoprize
