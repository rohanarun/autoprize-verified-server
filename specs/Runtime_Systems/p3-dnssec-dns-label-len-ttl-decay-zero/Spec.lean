namespace Autoprize

def PDnsLabelLen7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDnsLabelLen7RemTTL ttl e2 ≤ PDnsLabelLen7RemTTL ttl e1 ∧ PDnsLabelLen7RemTTL ttl ttl = 0

end Autoprize
