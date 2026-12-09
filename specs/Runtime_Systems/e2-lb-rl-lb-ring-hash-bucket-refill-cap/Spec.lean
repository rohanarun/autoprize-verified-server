namespace Autoprize

def PLbRingHash2Refill (tokens added : Nat) : Nat := min (tokens + added) 1024

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 1024 →
    t ≤ PLbRingHash2Refill t a ∧ PLbRingHash2Refill t a ≤ 1024

end Autoprize
