namespace Autoprize

def PRlCodelSojourn2Refill (tokens added : Nat) : Nat := min (tokens + added) 100

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 100 →
    t ≤ PRlCodelSojourn2Refill t a ∧ PRlCodelSojourn2Refill t a ≤ 100

end Autoprize
