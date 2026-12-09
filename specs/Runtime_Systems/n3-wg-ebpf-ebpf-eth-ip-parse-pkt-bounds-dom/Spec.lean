namespace Autoprize

def PEbpfEthIpParse0CanRead (off pktEnd : Nat) : Bool := decide (off + 34 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PEbpfEthIpParse0CanRead off pktEnd = true →
    off ≤ off + 34 ∧ off + 34 ≤ pktEnd

end Autoprize
