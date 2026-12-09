namespace Autoprize

def PTls13AlertFatal7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13AlertFatal7UpdateGoaway (PTls13AlertFatal7UpdateGoaway c p1) p2 ≤ c ∧
    PTls13AlertFatal7UpdateGoaway (PTls13AlertFatal7UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13AlertFatal7UpdateGoaway (PTls13AlertFatal7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
