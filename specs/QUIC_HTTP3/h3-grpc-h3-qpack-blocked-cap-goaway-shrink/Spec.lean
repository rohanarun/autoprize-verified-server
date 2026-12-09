namespace Autoprize

def PH3QpackBlockedCap7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PH3QpackBlockedCap7UpdateGoaway (PH3QpackBlockedCap7UpdateGoaway c p1) p2 ≤ c ∧
    PH3QpackBlockedCap7UpdateGoaway (PH3QpackBlockedCap7UpdateGoaway c p1) p2 ≤ p1 ∧
    PH3QpackBlockedCap7UpdateGoaway (PH3QpackBlockedCap7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
