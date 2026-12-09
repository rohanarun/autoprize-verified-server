namespace Autoprize

def PE2eCrashRecFull0Allow (tlsOk frameOk authzOk : Bool) : Bool :=
  tlsOk && frameOk && authzOk

def Statement : Prop :=
  ∀ t f a : Bool, PE2eCrashRecFull0Allow t f a = true → t = true ∧ f = true ∧ a = true

end Autoprize
