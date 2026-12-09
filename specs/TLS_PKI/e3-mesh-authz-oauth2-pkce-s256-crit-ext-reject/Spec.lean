namespace Autoprize

def POauth2PkceS2564ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, POauth2PkceS2564ExtOk c k = true → c = true → k = true

end Autoprize
