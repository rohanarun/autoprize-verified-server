namespace Autoprize

def PEbpfEthIpParse4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 34 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PEbpfEthIpParse4CanFree r m = true → r < m

end Autoprize
