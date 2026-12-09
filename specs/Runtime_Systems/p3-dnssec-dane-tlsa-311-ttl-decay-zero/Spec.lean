namespace Autoprize

def PDaneTlsa3117RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDaneTlsa3117RemTTL ttl e2 ≤ PDaneTlsa3117RemTTL ttl e1 ∧ PDaneTlsa3117RemTTL ttl ttl = 0

end Autoprize
