namespace Autoprize

def PQuicPnSpaceSep2Refill (tokens added : Nat) : Nat := min (tokens + added) 1024

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 1024 →
    t ≤ PQuicPnSpaceSep2Refill t a ∧ PQuicPnSpaceSep2Refill t a ≤ 1024

end Autoprize
