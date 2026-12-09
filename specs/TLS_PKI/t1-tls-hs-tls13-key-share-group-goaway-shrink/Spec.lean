namespace Autoprize

def PTls13KeyShareGroup7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13KeyShareGroup7UpdateGoaway (PTls13KeyShareGroup7UpdateGoaway c p1) p2 ≤ c ∧
    PTls13KeyShareGroup7UpdateGoaway (PTls13KeyShareGroup7UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13KeyShareGroup7UpdateGoaway (PTls13KeyShareGroup7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
