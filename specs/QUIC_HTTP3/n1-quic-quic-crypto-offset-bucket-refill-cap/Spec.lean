namespace Autoprize

def PQuicCryptoOffset2Refill (tokens added : Nat) : Nat := min (tokens + added) 16384

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 16384 →
    t ≤ PQuicCryptoOffset2Refill t a ∧ PQuicCryptoOffset2Refill t a ≤ 16384

end Autoprize
