namespace Autoprize

def PProxyHedgeCap7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyHedgeCap7UpdateGoaway (PProxyHedgeCap7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyHedgeCap7UpdateGoaway (PProxyHedgeCap7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyHedgeCap7UpdateGoaway (PProxyHedgeCap7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
