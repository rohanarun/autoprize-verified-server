namespace Autoprize

def PTls13SniMatch7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13SniMatch7UpdateGoaway (PTls13SniMatch7UpdateGoaway c p1) p2 ≤ c ∧
    PTls13SniMatch7UpdateGoaway (PTls13SniMatch7UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13SniMatch7UpdateGoaway (PTls13SniMatch7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
