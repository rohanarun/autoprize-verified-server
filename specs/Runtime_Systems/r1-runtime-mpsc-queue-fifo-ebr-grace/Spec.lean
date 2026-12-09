namespace Autoprize

def PMpscQueueFifo4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 1 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PMpscQueueFifo4CanFree r m = true → r < m

end Autoprize
