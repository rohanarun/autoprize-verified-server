namespace Autoprize

def PH2ContinuationAtom2Refill (tokens added : Nat) : Nat := min (tokens + added) 16384

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 16384 →
    t ≤ PH2ContinuationAtom2Refill t a ∧ PH2ContinuationAtom2Refill t a ≤ 16384

end Autoprize
