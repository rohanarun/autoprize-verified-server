namespace Autoprize

def PH3QpackKrcMono7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PH3QpackKrcMono7UpdateGoaway (PH3QpackKrcMono7UpdateGoaway c p1) p2 ≤ c ∧
    PH3QpackKrcMono7UpdateGoaway (PH3QpackKrcMono7UpdateGoaway c p1) p2 ≤ p1 ∧
    PH3QpackKrcMono7UpdateGoaway (PH3QpackKrcMono7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
