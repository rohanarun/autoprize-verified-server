namespace Autoprize

def PDohRfc8484Wire7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDohRfc8484Wire7RemTTL ttl e2 ≤ PDohRfc8484Wire7RemTTL ttl e1 ∧ PDohRfc8484Wire7RemTTL ttl ttl = 0

end Autoprize
