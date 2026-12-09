namespace Autoprize

def PRlPriorityShed2Refill (tokens added : Nat) : Nat := min (tokens + added) 100

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 100 →
    t ≤ PRlPriorityShed2Refill t a ∧ PRlPriorityShed2Refill t a ≤ 100

end Autoprize
