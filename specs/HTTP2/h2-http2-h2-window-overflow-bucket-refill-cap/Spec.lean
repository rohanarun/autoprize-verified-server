namespace Autoprize

def PH2WindowOverflow2Refill (tokens added : Nat) : Nat := min (tokens + added) 2147483647

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 2147483647 →
    t ≤ PH2WindowOverflow2Refill t a ∧ PH2WindowOverflow2Refill t a ≤ 2147483647

end Autoprize
