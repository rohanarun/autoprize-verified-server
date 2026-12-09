namespace Autoprize

def PDnssecAdBit7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDnssecAdBit7RemTTL ttl e2 ≤ PDnssecAdBit7RemTTL ttl e1 ∧ PDnssecAdBit7RemTTL ttl ttl = 0

end Autoprize
