namespace Autoprize

def PHttp11KeepaliveDrain7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PHttp11KeepaliveDrain7RemTTL ttl e2 ≤ PHttp11KeepaliveDrain7RemTTL ttl e1 ∧ PHttp11KeepaliveDrain7RemTTL ttl ttl = 0

end Autoprize
