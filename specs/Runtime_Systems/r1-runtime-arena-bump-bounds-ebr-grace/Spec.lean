namespace Autoprize

def PArenaBumpBounds4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 16 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PArenaBumpBounds4CanFree r m = true → r < m

end Autoprize
