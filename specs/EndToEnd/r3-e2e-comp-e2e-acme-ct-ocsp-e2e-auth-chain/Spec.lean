namespace Autoprize

def PE2eAcmeCtOcsp0Allow (tlsOk frameOk authzOk : Bool) : Bool :=
  tlsOk && frameOk && authzOk

def Statement : Prop :=
  ∀ t f a : Bool, PE2eAcmeCtOcsp0Allow t f a = true → t = true ∧ f = true ∧ a = true

end Autoprize
