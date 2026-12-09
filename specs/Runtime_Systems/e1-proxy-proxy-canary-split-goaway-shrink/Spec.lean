namespace Autoprize

def PProxyCanarySplit7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyCanarySplit7UpdateGoaway (PProxyCanarySplit7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyCanarySplit7UpdateGoaway (PProxyCanarySplit7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyCanarySplit7UpdateGoaway (PProxyCanarySplit7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
