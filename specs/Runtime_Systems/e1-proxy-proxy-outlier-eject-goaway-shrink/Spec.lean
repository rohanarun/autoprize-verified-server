namespace Autoprize

def PProxyOutlierEject7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyOutlierEject7UpdateGoaway (PProxyOutlierEject7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyOutlierEject7UpdateGoaway (PProxyOutlierEject7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyOutlierEject7UpdateGoaway (PProxyOutlierEject7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
