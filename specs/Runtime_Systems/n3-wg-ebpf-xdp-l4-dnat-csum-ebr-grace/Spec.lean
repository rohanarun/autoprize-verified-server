namespace Autoprize

def PXdpL4DnatCsum4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 40 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PXdpL4DnatCsum4CanFree r m = true → r < m

end Autoprize
