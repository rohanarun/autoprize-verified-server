namespace Autoprize

def PE2eJwtCorsCsrf0Allow (tlsOk frameOk authzOk : Bool) : Bool :=
  tlsOk && frameOk && authzOk

def Statement : Prop :=
  ∀ t f a : Bool, PE2eJwtCorsCsrf0Allow t f a = true → t = true ∧ f = true ∧ a = true

end Autoprize
