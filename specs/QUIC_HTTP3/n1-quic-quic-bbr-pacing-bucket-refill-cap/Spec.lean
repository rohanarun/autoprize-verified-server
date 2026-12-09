namespace Autoprize

def PQuicBbrPacing2Refill (tokens added : Nat) : Nat := min (tokens + added) 65536

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 65536 →
    t ≤ PQuicBbrPacing2Refill t a ∧ PQuicBbrPacing2Refill t a ≤ 65536

end Autoprize
