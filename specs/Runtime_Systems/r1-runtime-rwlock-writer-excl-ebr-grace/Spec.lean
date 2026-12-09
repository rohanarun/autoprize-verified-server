namespace Autoprize

def PRwlockWriterExcl4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 1 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PRwlockWriterExcl4CanFree r m = true → r < m

end Autoprize
