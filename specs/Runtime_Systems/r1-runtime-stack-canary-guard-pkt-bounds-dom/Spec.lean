namespace Autoprize

def PStackCanaryGuard0CanRead (off pktEnd : Nat) : Bool := decide (off + 4096 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PStackCanaryGuard0CanRead off pktEnd = true →
    off ≤ off + 4096 ∧ off + 4096 ≤ pktEnd

end Autoprize
