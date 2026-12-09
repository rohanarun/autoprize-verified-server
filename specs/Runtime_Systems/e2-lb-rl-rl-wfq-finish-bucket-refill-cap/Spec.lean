namespace Autoprize

def PRlWfqFinish2Refill (tokens added : Nat) : Nat := min (tokens + added) 4096

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 4096 →
    t ≤ PRlWfqFinish2Refill t a ∧ PRlWfqFinish2Refill t a ≤ 4096

end Autoprize
