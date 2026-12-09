namespace Autoprize

def PE2eQuicH3Grpc0Allow (tlsOk frameOk authzOk : Bool) : Bool :=
  tlsOk && frameOk && authzOk

def Statement : Prop :=
  ∀ t f a : Bool, PE2eQuicH3Grpc0Allow t f a = true → t = true ∧ f = true ∧ a = true

end Autoprize
