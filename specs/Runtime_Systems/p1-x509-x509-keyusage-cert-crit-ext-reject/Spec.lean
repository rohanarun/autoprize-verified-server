namespace Autoprize

def PX509KeyusageCert4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, PX509KeyusageCert4ExtOk c k = true → c = true → k = true

end Autoprize
