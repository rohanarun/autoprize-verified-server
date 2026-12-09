namespace Autoprize

def PWgCookieMac10CanRead (off pktEnd : Nat) : Bool := decide (off + 16 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PWgCookieMac10CanRead off pktEnd = true →
    off ≤ off + 16 ∧ off + 16 ≤ pktEnd

end Autoprize
