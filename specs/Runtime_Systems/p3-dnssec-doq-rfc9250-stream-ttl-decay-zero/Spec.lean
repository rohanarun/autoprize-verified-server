namespace Autoprize

def PDoqRfc9250Stream7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDoqRfc9250Stream7RemTTL ttl e2 ≤ PDoqRfc9250Stream7RemTTL ttl e1 ∧ PDoqRfc9250Stream7RemTTL ttl ttl = 0

end Autoprize
