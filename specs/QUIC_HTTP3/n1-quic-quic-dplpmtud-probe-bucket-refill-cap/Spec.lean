namespace Autoprize

def PQuicDplpmtudProbe2Refill (tokens added : Nat) : Nat := min (tokens + added) 1500

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 1500 →
    t ≤ PQuicDplpmtudProbe2Refill t a ∧ PQuicDplpmtudProbe2Refill t a ≤ 1500

end Autoprize
