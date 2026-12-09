namespace Autoprize

def PDnsCompPtrFwd7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDnsCompPtrFwd7RemTTL ttl e2 ≤ PDnsCompPtrFwd7RemTTL ttl e1 ∧ PDnsCompPtrFwd7RemTTL ttl ttl = 0

end Autoprize
