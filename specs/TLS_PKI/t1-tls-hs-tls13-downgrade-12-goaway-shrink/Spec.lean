namespace Autoprize

def PTls13Downgrade127UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13Downgrade127UpdateGoaway (PTls13Downgrade127UpdateGoaway c p1) p2 ≤ c ∧
    PTls13Downgrade127UpdateGoaway (PTls13Downgrade127UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13Downgrade127UpdateGoaway (PTls13Downgrade127UpdateGoaway c p1) p2 ≤ p2

end Autoprize
