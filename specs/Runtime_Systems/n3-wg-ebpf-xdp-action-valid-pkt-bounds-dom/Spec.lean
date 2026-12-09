namespace Autoprize

def PXdpActionValid0CanRead (off pktEnd : Nat) : Bool := decide (off + 14 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PXdpActionValid0CanRead off pktEnd = true →
    off ≤ off + 14 ∧ off + 14 ≤ pktEnd

end Autoprize
