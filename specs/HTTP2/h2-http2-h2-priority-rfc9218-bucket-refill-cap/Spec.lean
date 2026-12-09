namespace Autoprize

def PH2PriorityRfc92182Refill (tokens added : Nat) : Nat := min (tokens + added) 8

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 8 →
    t ≤ PH2PriorityRfc92182Refill t a ∧ PH2PriorityRfc92182Refill t a ≤ 8

end Autoprize
