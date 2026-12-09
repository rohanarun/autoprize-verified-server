namespace Autoprize

def PE2eTracePropFull0Allow (tlsOk frameOk authzOk : Bool) : Bool :=
  tlsOk && frameOk && authzOk

def Statement : Prop :=
  ∀ t f a : Bool, PE2eTracePropFull0Allow t f a = true → t = true ∧ f = true ∧ a = true

end Autoprize
