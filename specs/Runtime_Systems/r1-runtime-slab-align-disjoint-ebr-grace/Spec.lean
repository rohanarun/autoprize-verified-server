namespace Autoprize

def PSlabAlignDisjoint4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 64 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PSlabAlignDisjoint4CanFree r m = true → r < m

end Autoprize
