namespace Autoprize

def PLbMaglevPerm2Refill (tokens added : Nat) : Nat := min (tokens + added) 65537

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 65537 →
    t ≤ PLbMaglevPerm2Refill t a ∧ PLbMaglevPerm2Refill t a ≤ 65537

end Autoprize
