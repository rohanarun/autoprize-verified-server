namespace Autoprize

def PLbHrwRendezvous2Refill (tokens added : Nat) : Nat := min (tokens + added) 256

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 256 →
    t ≤ PLbHrwRendezvous2Refill t a ∧ PLbHrwRendezvous2Refill t a ≤ 256

end Autoprize
