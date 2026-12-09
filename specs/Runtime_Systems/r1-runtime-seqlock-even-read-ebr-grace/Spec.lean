namespace Autoprize

def PSeqlockEvenRead4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 2 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PSeqlockEvenRead4CanFree r m = true → r < m

end Autoprize
