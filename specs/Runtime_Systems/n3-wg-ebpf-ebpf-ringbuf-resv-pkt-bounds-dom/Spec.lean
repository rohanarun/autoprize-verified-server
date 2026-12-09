namespace Autoprize

def PEbpfRingbufResv0CanRead (off pktEnd : Nat) : Bool := decide (off + 64 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PEbpfRingbufResv0CanRead off pktEnd = true →
    off ≤ off + 64 ∧ off + 64 ≤ pktEnd

end Autoprize
