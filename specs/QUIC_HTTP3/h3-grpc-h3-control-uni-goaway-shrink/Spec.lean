namespace Autoprize

def PH3ControlUni7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PH3ControlUni7UpdateGoaway (PH3ControlUni7UpdateGoaway c p1) p2 ≤ c ∧
    PH3ControlUni7UpdateGoaway (PH3ControlUni7UpdateGoaway c p1) p2 ≤ p1 ∧
    PH3ControlUni7UpdateGoaway (PH3ControlUni7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
