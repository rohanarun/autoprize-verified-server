namespace Autoprize

def PXdpSynproxyChk0CanRead (off pktEnd : Nat) : Bool := decide (off + 54 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PXdpSynproxyChk0CanRead off pktEnd = true →
    off ≤ off + 54 ∧ off + 54 ≤ pktEnd

end Autoprize
