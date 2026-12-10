namespace Autoprize

def PZ1ClosureFull0rttIdemp0Gate (osOk tlsOk frameOk authzOk : Bool) : Bool :=
  osOk && tlsOk && frameOk && authzOk

def Statement : Prop :=
  ∀ a b c d : Bool, PZ1ClosureFull0rttIdemp0Gate a b c d = true →
    a = true ∧ b = true ∧ c = true ∧ d = true

end Autoprize
