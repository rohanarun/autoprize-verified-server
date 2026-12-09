namespace Autoprize

def PFutexWaitWake0CanRead (off pktEnd : Nat) : Bool := decide (off + 1 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PFutexWaitWake0CanRead off pktEnd = true →
    off ≤ off + 1 ∧ off + 1 ≤ pktEnd

end Autoprize
