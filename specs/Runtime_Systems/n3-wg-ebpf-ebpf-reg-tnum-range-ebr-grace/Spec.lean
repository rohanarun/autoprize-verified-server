namespace Autoprize

def PEbpfRegTnumRange4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 8 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PEbpfRegTnumRange4CanFree r m = true → r < m

end Autoprize
