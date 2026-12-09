namespace Autoprize

def PSeqlockEvenRead0CanRead (off pktEnd : Nat) : Bool := decide (off + 2 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PSeqlockEvenRead0CanRead off pktEnd = true →
    off ≤ off + 2 ∧ off + 2 ≤ pktEnd

end Autoprize
