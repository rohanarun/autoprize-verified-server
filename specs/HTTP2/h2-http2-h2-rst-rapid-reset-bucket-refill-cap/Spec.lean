namespace Autoprize

def PH2RstRapidReset2Refill (tokens added : Nat) : Nat := min (tokens + added) 100

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 100 →
    t ≤ PH2RstRapidReset2Refill t a ∧ PH2RstRapidReset2Refill t a ≤ 100

end Autoprize
