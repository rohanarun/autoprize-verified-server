namespace Autoprize

def PQuicStatelessReset2Refill (tokens added : Nat) : Nat := min (tokens + added) 64

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 64 →
    t ≤ PQuicStatelessReset2Refill t a ∧ PQuicStatelessReset2Refill t a ≤ 64

end Autoprize
