namespace Autoprize

def PDotRfc7858Len7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDotRfc7858Len7RemTTL ttl e2 ≤ PDotRfc7858Len7RemTTL ttl e1 ∧ PDotRfc7858Len7RemTTL ttl ttl = 0

end Autoprize
