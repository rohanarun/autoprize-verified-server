namespace Autoprize

def PWgNoiseInit0CanRead (off pktEnd : Nat) : Bool := decide (off + 32 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PWgNoiseInit0CanRead off pktEnd = true →
    off ≤ off + 32 ∧ off + 32 ≤ pktEnd

end Autoprize
