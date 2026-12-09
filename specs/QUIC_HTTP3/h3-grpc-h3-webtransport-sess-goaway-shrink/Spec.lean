namespace Autoprize

def PH3WebtransportSess7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PH3WebtransportSess7UpdateGoaway (PH3WebtransportSess7UpdateGoaway c p1) p2 ≤ c ∧
    PH3WebtransportSess7UpdateGoaway (PH3WebtransportSess7UpdateGoaway c p1) p2 ≤ p1 ∧
    PH3WebtransportSess7UpdateGoaway (PH3WebtransportSess7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
