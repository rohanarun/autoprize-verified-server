namespace Autoprize

def PQuicRttEwma2Refill (tokens added : Nat) : Nat := min (tokens + added) 1000

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 1000 →
    t ≤ PQuicRttEwma2Refill t a ∧ PQuicRttEwma2Refill t a ≤ 1000

end Autoprize
