namespace Autoprize

def PQuicPtoBackoff2Refill (tokens added : Nat) : Nat := min (tokens + added) 60000

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 60000 →
    t ≤ PQuicPtoBackoff2Refill t a ∧ PQuicPtoBackoff2Refill t a ≤ 60000

end Autoprize
