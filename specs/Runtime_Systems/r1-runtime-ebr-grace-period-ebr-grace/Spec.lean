namespace Autoprize

def PEbrGracePeriod4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 3 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PEbrGracePeriod4CanFree r m = true → r < m

end Autoprize
