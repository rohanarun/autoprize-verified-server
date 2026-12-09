namespace Autoprize

def PXdpSynproxyChk4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 54 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PXdpSynproxyChk4CanFree r m = true → r < m

end Autoprize
