namespace Autoprize

def PPrioAgingPos4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 1 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PPrioAgingPos4CanFree r m = true → r < m

end Autoprize
