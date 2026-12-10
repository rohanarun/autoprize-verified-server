namespace Autoprize

def PM1MemsafeLinearOwnMove3DerefOk (handleGen slotGen : Nat) : Bool := decide (handleGen = slotGen)

def Statement : Prop :=
  ∀ g : Nat, PM1MemsafeLinearOwnMove3DerefOk g (g + 1) = false

end Autoprize
