namespace Autoprize

def PRlGlobalSync2Refill (tokens added : Nat) : Nat := min (tokens + added) 10000

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 10000 →
    t ≤ PRlGlobalSync2Refill t a ∧ PRlGlobalSync2Refill t a ≤ 10000

end Autoprize
