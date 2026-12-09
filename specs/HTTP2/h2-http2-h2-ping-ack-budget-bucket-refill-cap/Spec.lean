namespace Autoprize

def PH2PingAckBudget2Refill (tokens added : Nat) : Nat := min (tokens + added) 64

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 64 →
    t ≤ PH2PingAckBudget2Refill t a ∧ PH2PingAckBudget2Refill t a ≤ 64

end Autoprize
