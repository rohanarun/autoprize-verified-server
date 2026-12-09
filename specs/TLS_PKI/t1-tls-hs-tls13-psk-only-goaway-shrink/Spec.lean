namespace Autoprize

def PTls13PskOnly7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13PskOnly7UpdateGoaway (PTls13PskOnly7UpdateGoaway c p1) p2 ≤ c ∧
    PTls13PskOnly7UpdateGoaway (PTls13PskOnly7UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13PskOnly7UpdateGoaway (PTls13PskOnly7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
