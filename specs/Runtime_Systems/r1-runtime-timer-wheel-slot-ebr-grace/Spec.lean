namespace Autoprize

def PTimerWheelSlot4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 16 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PTimerWheelSlot4CanFree r m = true → r < m

end Autoprize
