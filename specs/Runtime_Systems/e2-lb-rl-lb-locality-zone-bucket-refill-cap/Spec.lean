namespace Autoprize

def PLbLocalityZone2Refill (tokens added : Nat) : Nat := min (tokens + added) 100

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 100 →
    t ≤ PLbLocalityZone2Refill t a ∧ PLbLocalityZone2Refill t a ≤ 100

end Autoprize
