namespace Autoprize

def PH2GoawayLastid2Refill (tokens added : Nat) : Nat := min (tokens + added) 1024

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 1024 →
    t ≤ PH2GoawayLastid2Refill t a ∧ PH2GoawayLastid2Refill t a ≤ 1024

end Autoprize
