namespace Autoprize

def PEbrGracePeriod0CanRead (off pktEnd : Nat) : Bool := decide (off + 3 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PEbrGracePeriod0CanRead off pktEnd = true →
    off ≤ off + 3 ∧ off + 3 ≤ pktEnd

end Autoprize
