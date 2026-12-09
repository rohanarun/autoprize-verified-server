namespace Autoprize

def PXdpAclTrie4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 32 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PXdpAclTrie4CanFree r m = true → r < m

end Autoprize
