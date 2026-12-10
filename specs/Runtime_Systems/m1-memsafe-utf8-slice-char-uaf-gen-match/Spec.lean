namespace Autoprize

def PM1MemsafeUtf8SliceChar3DerefOk (handleGen slotGen : Nat) : Bool := decide (handleGen = slotGen)

def Statement : Prop :=
  ∀ g : Nat, PM1MemsafeUtf8SliceChar3DerefOk g (g + 1) = false

end Autoprize
