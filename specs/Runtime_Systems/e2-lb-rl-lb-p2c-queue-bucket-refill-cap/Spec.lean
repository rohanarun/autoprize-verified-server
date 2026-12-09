namespace Autoprize

def PLbP2cQueue2Refill (tokens added : Nat) : Nat := min (tokens + added) 128

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 128 →
    t ≤ PLbP2cQueue2Refill t a ∧ PLbP2cQueue2Refill t a ≤ 128

end Autoprize
