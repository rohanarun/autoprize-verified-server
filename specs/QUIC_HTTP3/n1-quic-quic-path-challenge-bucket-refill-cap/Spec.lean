namespace Autoprize

def PQuicPathChallenge2Refill (tokens added : Nat) : Nat := min (tokens + added) 16

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 16 →
    t ≤ PQuicPathChallenge2Refill t a ∧ PQuicPathChallenge2Refill t a ≤ 16

end Autoprize
