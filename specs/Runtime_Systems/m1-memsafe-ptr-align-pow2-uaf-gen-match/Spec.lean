namespace Autoprize

def PM1MemsafePtrAlignPow23DerefOk (handleGen slotGen : Nat) : Bool := decide (handleGen = slotGen)

def Statement : Prop :=
  ∀ g : Nat, PM1MemsafePtrAlignPow23DerefOk g (g + 1) = false

end Autoprize
