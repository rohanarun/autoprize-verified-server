namespace Autoprize

def PH3GreaseFrameSkip7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PH3GreaseFrameSkip7UpdateGoaway (PH3GreaseFrameSkip7UpdateGoaway c p1) p2 ≤ c ∧
    PH3GreaseFrameSkip7UpdateGoaway (PH3GreaseFrameSkip7UpdateGoaway c p1) p2 ≤ p1 ∧
    PH3GreaseFrameSkip7UpdateGoaway (PH3GreaseFrameSkip7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
