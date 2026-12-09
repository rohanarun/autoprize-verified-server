namespace Autoprize

def PDnsBailiwickCheck7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDnsBailiwickCheck7RemTTL ttl e2 ≤ PDnsBailiwickCheck7RemTTL ttl e1 ∧ PDnsBailiwickCheck7RemTTL ttl ttl = 0

end Autoprize
