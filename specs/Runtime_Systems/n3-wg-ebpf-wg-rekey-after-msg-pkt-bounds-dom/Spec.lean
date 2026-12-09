namespace Autoprize

def PWgRekeyAfterMsg0CanRead (off pktEnd : Nat) : Bool := decide (off + 1 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PWgRekeyAfterMsg0CanRead off pktEnd = true →
    off ≤ off + 1 ∧ off + 1 ≤ pktEnd

end Autoprize
