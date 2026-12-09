namespace Autoprize

def PIouringSqWrap4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 64 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PIouringSqWrap4CanFree r m = true → r < m

end Autoprize
