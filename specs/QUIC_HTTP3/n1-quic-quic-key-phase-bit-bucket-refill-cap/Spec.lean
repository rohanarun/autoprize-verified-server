namespace Autoprize

def PQuicKeyPhaseBit2Refill (tokens added : Nat) : Nat := min (tokens + added) 32

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 32 →
    t ≤ PQuicKeyPhaseBit2Refill t a ∧ PQuicKeyPhaseBit2Refill t a ≤ 32

end Autoprize
