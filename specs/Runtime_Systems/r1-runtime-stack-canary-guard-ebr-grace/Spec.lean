namespace Autoprize

def PStackCanaryGuard4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 4096 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PStackCanaryGuard4CanFree r m = true → r < m

end Autoprize
