namespace Autoprize

def PDns0x20CaseBind7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDns0x20CaseBind7RemTTL ttl e2 ≤ PDns0x20CaseBind7RemTTL ttl e1 ∧ PDns0x20CaseBind7RemTTL ttl ttl = 0

end Autoprize
