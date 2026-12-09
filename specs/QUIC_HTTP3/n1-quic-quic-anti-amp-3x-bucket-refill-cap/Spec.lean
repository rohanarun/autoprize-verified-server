namespace Autoprize

def PQuicAntiAmp3x2Refill (tokens added : Nat) : Nat := min (tokens + added) 3600

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 3600 →
    t ≤ PQuicAntiAmp3x2Refill t a ∧ PQuicAntiAmp3x2Refill t a ≤ 3600

end Autoprize
