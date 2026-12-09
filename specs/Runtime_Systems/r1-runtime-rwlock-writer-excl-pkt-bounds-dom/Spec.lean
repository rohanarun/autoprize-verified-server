namespace Autoprize

def PRwlockWriterExcl0CanRead (off pktEnd : Nat) : Bool := decide (off + 1 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PRwlockWriterExcl0CanRead off pktEnd = true →
    off ≤ off + 1 ∧ off + 1 ≤ pktEnd

end Autoprize
