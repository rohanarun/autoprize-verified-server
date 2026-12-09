namespace Autoprize

def PQuicCubicCwnd2Refill (tokens added : Nat) : Nat := min (tokens + added) 131072

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 131072 →
    t ≤ PQuicCubicCwnd2Refill t a ∧ PQuicCubicCwnd2Refill t a ≤ 131072

end Autoprize
