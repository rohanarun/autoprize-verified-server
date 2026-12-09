namespace Autoprize

def PQuicMaxStreamData2Refill (tokens added : Nat) : Nat := min (tokens + added) 32768

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 32768 →
    t ≤ PQuicMaxStreamData2Refill t a ∧ PQuicMaxStreamData2Refill t a ≤ 32768

end Autoprize
