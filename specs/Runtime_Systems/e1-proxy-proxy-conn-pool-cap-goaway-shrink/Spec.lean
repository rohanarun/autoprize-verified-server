namespace Autoprize

def PProxyConnPoolCap7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyConnPoolCap7UpdateGoaway (PProxyConnPoolCap7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyConnPoolCap7UpdateGoaway (PProxyConnPoolCap7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyConnPoolCap7UpdateGoaway (PProxyConnPoolCap7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
