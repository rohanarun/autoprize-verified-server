namespace Autoprize

def PProxyHopStrip7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyHopStrip7UpdateGoaway (PProxyHopStrip7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyHopStrip7UpdateGoaway (PProxyHopStrip7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyHopStrip7UpdateGoaway (PProxyHopStrip7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
