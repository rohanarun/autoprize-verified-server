namespace Autoprize

def PH2MaxConcStreams2Refill (tokens added : Nat) : Nat := min (tokens + added) 100

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 100 →
    t ≤ PH2MaxConcStreams2Refill t a ∧ PH2MaxConcStreams2Refill t a ≤ 100

end Autoprize
