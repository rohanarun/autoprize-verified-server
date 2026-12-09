namespace Autoprize

def PEbpfStack512b4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 8 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PEbpfStack512b4CanFree r m = true → r < m

end Autoprize
