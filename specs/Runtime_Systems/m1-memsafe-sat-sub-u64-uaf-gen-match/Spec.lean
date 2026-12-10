namespace Autoprize

def PM1MemsafeSatSubU643DerefOk (handleGen slotGen : Nat) : Bool := decide (handleGen = slotGen)

def Statement : Prop :=
  ∀ g : Nat, PM1MemsafeSatSubU643DerefOk g (g + 1) = false

end Autoprize
