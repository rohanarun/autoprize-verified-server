namespace Autoprize

def PRlLeakyBucket2Refill (tokens added : Nat) : Nat := min (tokens + added) 1000

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 1000 →
    t ≤ PRlLeakyBucket2Refill t a ∧ PRlLeakyBucket2Refill t a ≤ 1000

end Autoprize
