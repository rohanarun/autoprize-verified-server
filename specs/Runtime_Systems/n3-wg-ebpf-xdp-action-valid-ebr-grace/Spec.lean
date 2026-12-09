namespace Autoprize

def PXdpActionValid4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 14 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PXdpActionValid4CanFree r m = true → r < m

end Autoprize
