namespace Autoprize

def PProxyCbTriState7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyCbTriState7UpdateGoaway (PProxyCbTriState7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyCbTriState7UpdateGoaway (PProxyCbTriState7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyCbTriState7UpdateGoaway (PProxyCbTriState7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
