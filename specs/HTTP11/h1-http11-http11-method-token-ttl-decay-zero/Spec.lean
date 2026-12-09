namespace Autoprize

def PHttp11MethodToken7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PHttp11MethodToken7RemTTL ttl e2 ≤ PHttp11MethodToken7RemTTL ttl e1 ∧ PHttp11MethodToken7RemTTL ttl ttl = 0

end Autoprize
