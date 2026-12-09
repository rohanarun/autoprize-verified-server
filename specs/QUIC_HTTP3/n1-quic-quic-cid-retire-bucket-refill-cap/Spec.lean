namespace Autoprize

def PQuicCidRetire2Refill (tokens added : Nat) : Nat := min (tokens + added) 8

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 8 →
    t ≤ PQuicCidRetire2Refill t a ∧ PQuicCidRetire2Refill t a ≤ 8

end Autoprize
