namespace Autoprize

def PDnsCompPtrLoop7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDnsCompPtrLoop7RemTTL ttl e2 ≤ PDnsCompPtrLoop7RemTTL ttl e1 ∧ PDnsCompPtrLoop7RemTTL ttl ttl = 0

end Autoprize
