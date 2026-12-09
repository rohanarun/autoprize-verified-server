namespace Autoprize

def PDnssecKskZskRoll7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDnssecKskZskRoll7RemTTL ttl e2 ≤ PDnssecKskZskRoll7RemTTL ttl e1 ∧ PDnssecKskZskRoll7RemTTL ttl ttl = 0

end Autoprize
