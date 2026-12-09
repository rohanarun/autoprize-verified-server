namespace Autoprize

def PWgCryptokeyRoute0CanRead (off pktEnd : Nat) : Bool := decide (off + 32 ≤ pktEnd)

def Statement : Prop :=
  ∀ off pktEnd : Nat, PWgCryptokeyRoute0CanRead off pktEnd = true →
    off ≤ off + 32 ∧ off + 32 ≤ pktEnd

end Autoprize
