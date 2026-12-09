namespace Autoprize

def PEbpfRegTnumRange0CanRead (off pktEnd : Nat) : Bool := decide (off + 8 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PEbpfRegTnumRange0CanRead off pktEnd = true →
    off ≤ off + 8 ∧ off + 8 ≤ pktEnd

end Autoprize
