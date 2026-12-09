namespace Autoprize

def PE2eIngressTlsH20Allow (tlsOk frameOk authzOk : Bool) : Bool :=
  tlsOk && frameOk && authzOk

def Statement : Prop :=
  ∀ t f a : Bool, PE2eIngressTlsH20Allow t f a = true → t = true ∧ f = true ∧ a = true

end Autoprize
