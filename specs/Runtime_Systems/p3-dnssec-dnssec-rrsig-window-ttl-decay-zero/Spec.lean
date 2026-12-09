namespace Autoprize

def PDnssecRrsigWindow7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDnssecRrsigWindow7RemTTL ttl e2 ≤ PDnssecRrsigWindow7RemTTL ttl e1 ∧ PDnssecRrsigWindow7RemTTL ttl ttl = 0

end Autoprize
