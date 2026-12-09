namespace Autoprize

def PEbpfPktBounds4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 14 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PEbpfPktBounds4CanFree r m = true → r < m

end Autoprize
