namespace Autoprize

def PH2InitWindowDelta2Refill (tokens added : Nat) : Nat := min (tokens + added) 65535

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 65535 →
    t ≤ PH2InitWindowDelta2Refill t a ∧ PH2InitWindowDelta2Refill t a ≤ 65535

end Autoprize
