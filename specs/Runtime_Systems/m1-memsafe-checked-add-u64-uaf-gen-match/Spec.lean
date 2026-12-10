namespace Autoprize

def PM1MemsafeCheckedAddU643DerefOk (handleGen slotGen : Nat) : Bool := decide (handleGen = slotGen)

def Statement : Prop :=
  ∀ g : Nat, PM1MemsafeCheckedAddU643DerefOk g (g + 1) = false

end Autoprize
