namespace Autoprize

def PH3QpackEncStream7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PH3QpackEncStream7UpdateGoaway (PH3QpackEncStream7UpdateGoaway c p1) p2 ≤ c ∧
    PH3QpackEncStream7UpdateGoaway (PH3QpackEncStream7UpdateGoaway c p1) p2 ≤ p1 ∧
    PH3QpackEncStream7UpdateGoaway (PH3QpackEncStream7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
