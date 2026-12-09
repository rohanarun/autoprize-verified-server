namespace Autoprize

def PRlFixedWindow2Refill (tokens added : Nat) : Nat := min (tokens + added) 1000

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 1000 →
    t ≤ PRlFixedWindow2Refill t a ∧ PRlFixedWindow2Refill t a ≤ 1000

end Autoprize
