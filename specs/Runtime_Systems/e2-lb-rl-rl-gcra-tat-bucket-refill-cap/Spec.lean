namespace Autoprize

def PRlGcraTat2Refill (tokens added : Nat) : Nat := min (tokens + added) 10000

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 10000 →
    t ≤ PRlGcraTat2Refill t a ∧ PRlGcraTat2Refill t a ≤ 10000

end Autoprize
