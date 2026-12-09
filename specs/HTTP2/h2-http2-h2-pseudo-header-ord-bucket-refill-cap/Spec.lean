namespace Autoprize

def PH2PseudoHeaderOrd2Refill (tokens added : Nat) : Nat := min (tokens + added) 16

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 16 →
    t ≤ PH2PseudoHeaderOrd2Refill t a ∧ PH2PseudoHeaderOrd2Refill t a ≤ 16

end Autoprize
