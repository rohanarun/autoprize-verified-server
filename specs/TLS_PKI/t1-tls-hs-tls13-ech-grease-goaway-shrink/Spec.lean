namespace Autoprize

def PTls13EchGrease7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13EchGrease7UpdateGoaway (PTls13EchGrease7UpdateGoaway c p1) p2 ≤ c ∧
    PTls13EchGrease7UpdateGoaway (PTls13EchGrease7UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13EchGrease7UpdateGoaway (PTls13EchGrease7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
