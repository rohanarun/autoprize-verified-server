namespace Autoprize

def PQuicVarintEnc2Refill (tokens added : Nat) : Nat := min (tokens + added) 16384

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 16384 →
    t ≤ PQuicVarintEnc2Refill t a ∧ PQuicVarintEnc2Refill t a ≤ 16384

end Autoprize
