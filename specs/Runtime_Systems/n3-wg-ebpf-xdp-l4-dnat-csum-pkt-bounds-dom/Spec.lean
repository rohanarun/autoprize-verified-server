namespace Autoprize

def PXdpL4DnatCsum0CanRead (off pktEnd : Nat) : Bool := decide (off + 40 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PXdpL4DnatCsum0CanRead off pktEnd = true →
    off ≤ off + 40 ∧ off + 40 ≤ pktEnd

end Autoprize
