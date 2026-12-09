namespace Autoprize

def PWgReplay20484CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 1 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PWgReplay20484CanFree r m = true → r < m

end Autoprize
