namespace Autoprize

def PDnsEdns0Udp7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDnsEdns0Udp7RemTTL ttl e2 ≤ PDnsEdns0Udp7RemTTL ttl e1 ∧ PDnsEdns0Udp7RemTTL ttl ttl = 0

end Autoprize
