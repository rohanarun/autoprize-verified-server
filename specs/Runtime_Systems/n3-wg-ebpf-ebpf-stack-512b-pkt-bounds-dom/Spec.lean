namespace Autoprize

def PEbpfStack512b0CanRead (off pktEnd : Nat) : Bool := decide (off + 8 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PEbpfStack512b0CanRead off pktEnd = true →
    off ≤ off + 8 ∧ off + 8 ≤ pktEnd

end Autoprize
