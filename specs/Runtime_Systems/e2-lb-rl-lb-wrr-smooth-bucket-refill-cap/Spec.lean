namespace Autoprize

def PLbWrrSmooth2Refill (tokens added : Nat) : Nat := min (tokens + added) 100

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 100 →
    t ≤ PLbWrrSmooth2Refill t a ∧ PLbWrrSmooth2Refill t a ≤ 100

end Autoprize
