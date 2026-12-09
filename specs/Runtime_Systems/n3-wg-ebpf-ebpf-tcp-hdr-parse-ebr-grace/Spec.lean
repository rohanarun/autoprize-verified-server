namespace Autoprize

def PEbpfTcpHdrParse4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 54 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PEbpfTcpHdrParse4CanFree r m = true → r < m

end Autoprize
