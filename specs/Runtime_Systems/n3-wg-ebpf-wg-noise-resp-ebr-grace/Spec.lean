namespace Autoprize

def PWgNoiseResp4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 32 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PWgNoiseResp4CanFree r m = true → r < m

end Autoprize
