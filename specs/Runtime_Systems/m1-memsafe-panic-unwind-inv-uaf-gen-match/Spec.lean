namespace Autoprize

def PM1MemsafePanicUnwindInv3DerefOk (handleGen slotGen : Nat) : Bool := decide (handleGen = slotGen)

def Statement : Prop :=
  ∀ g : Nat, PM1MemsafePanicUnwindInv3DerefOk g (g + 1) = false

end Autoprize
