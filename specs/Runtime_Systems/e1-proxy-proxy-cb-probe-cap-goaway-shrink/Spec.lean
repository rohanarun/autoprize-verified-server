namespace Autoprize

def PProxyCbProbeCap7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyCbProbeCap7UpdateGoaway (PProxyCbProbeCap7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyCbProbeCap7UpdateGoaway (PProxyCbProbeCap7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyCbProbeCap7UpdateGoaway (PProxyCbProbeCap7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
