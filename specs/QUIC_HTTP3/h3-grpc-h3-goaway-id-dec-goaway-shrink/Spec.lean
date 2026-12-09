namespace Autoprize

def PH3GoawayIdDec7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PH3GoawayIdDec7UpdateGoaway (PH3GoawayIdDec7UpdateGoaway c p1) p2 ≤ c ∧
    PH3GoawayIdDec7UpdateGoaway (PH3GoawayIdDec7UpdateGoaway c p1) p2 ≤ p1 ∧
    PH3GoawayIdDec7UpdateGoaway (PH3GoawayIdDec7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
