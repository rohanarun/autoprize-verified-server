namespace Autoprize

def PDnssecNsec3Iter7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDnssecNsec3Iter7RemTTL ttl e2 ≤ PDnssecNsec3Iter7RemTTL ttl e1 ∧ PDnssecNsec3Iter7RemTTL ttl ttl = 0

end Autoprize
