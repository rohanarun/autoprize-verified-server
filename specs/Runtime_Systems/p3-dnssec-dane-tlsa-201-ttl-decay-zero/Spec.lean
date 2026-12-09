namespace Autoprize

def PDaneTlsa2017RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDaneTlsa2017RemTTL ttl e2 ≤ PDaneTlsa2017RemTTL ttl e1 ∧ PDaneTlsa2017RemTTL ttl ttl = 0

end Autoprize
