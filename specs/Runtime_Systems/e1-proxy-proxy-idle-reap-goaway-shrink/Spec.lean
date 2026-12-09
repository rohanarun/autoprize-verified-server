namespace Autoprize

def PProxyIdleReap7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyIdleReap7UpdateGoaway (PProxyIdleReap7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyIdleReap7UpdateGoaway (PProxyIdleReap7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyIdleReap7UpdateGoaway (PProxyIdleReap7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
