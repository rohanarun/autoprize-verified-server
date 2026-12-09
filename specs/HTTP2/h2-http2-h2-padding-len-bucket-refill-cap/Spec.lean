namespace Autoprize

def PH2PaddingLen2Refill (tokens added : Nat) : Nat := min (tokens + added) 255

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 255 →
    t ≤ PH2PaddingLen2Refill t a ∧ PH2PaddingLen2Refill t a ≤ 255

end Autoprize
