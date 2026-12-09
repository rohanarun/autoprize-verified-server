namespace Autoprize

def PDnssecNsecCover7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDnssecNsecCover7RemTTL ttl e2 ≤ PDnssecNsecCover7RemTTL ttl e1 ∧ PDnssecNsecCover7RemTTL ttl ttl = 0

end Autoprize
