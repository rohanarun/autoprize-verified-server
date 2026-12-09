namespace Autoprize

def PTls13Full1rtt7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13Full1rtt7UpdateGoaway (PTls13Full1rtt7UpdateGoaway c p1) p2 ≤ c ∧
    PTls13Full1rtt7UpdateGoaway (PTls13Full1rtt7UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13Full1rtt7UpdateGoaway (PTls13Full1rtt7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
