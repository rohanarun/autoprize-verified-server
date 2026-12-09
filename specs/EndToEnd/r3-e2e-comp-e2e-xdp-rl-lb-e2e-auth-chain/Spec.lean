namespace Autoprize

def PE2eXdpRlLb0Allow (tlsOk frameOk authzOk : Bool) : Bool :=
  tlsOk && frameOk && authzOk

def Statement : Prop :=
  ∀ t f a : Bool, PE2eXdpRlLb0Allow t f a = true → t = true ∧ f = true ∧ a = true

end Autoprize
