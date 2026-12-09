namespace Autoprize

def PQuicMaxStreams2Refill (tokens added : Nat) : Nat := min (tokens + added) 128

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 128 →
    t ≤ PQuicMaxStreams2Refill t a ∧ PQuicMaxStreams2Refill t a ≤ 128

end Autoprize
