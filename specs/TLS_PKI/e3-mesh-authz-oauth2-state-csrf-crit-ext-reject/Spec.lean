namespace Autoprize

def POauth2StateCsrf4ExtOk (isCritical isKnown : Bool) : Bool :=
  !isCritical || isKnown

def Statement : Prop :=
  ∀ c k : Bool, POauth2StateCsrf4ExtOk c k = true → c = true → k = true

end Autoprize
