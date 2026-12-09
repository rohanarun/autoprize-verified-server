namespace Autoprize

def PQuicNewrenoCwnd2Refill (tokens added : Nat) : Nat := min (tokens + added) 65536

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 65536 →
    t ≤ PQuicNewrenoCwnd2Refill t a ∧ PQuicNewrenoCwnd2Refill t a ≤ 65536

end Autoprize
