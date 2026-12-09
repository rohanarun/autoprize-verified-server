namespace Autoprize

def PEbpfMapNullChk4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 8 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PEbpfMapNullChk4CanFree r m = true → r < m

end Autoprize
