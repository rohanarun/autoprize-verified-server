namespace Autoprize

def PQuicLossThresh32Refill (tokens added : Nat) : Nat := min (tokens + added) 64

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 64 →
    t ≤ PQuicLossThresh32Refill t a ∧ PQuicLossThresh32Refill t a ≤ 64

end Autoprize
