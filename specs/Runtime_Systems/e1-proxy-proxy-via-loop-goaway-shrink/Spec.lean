namespace Autoprize

def PProxyViaLoop7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyViaLoop7UpdateGoaway (PProxyViaLoop7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyViaLoop7UpdateGoaway (PProxyViaLoop7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyViaLoop7UpdateGoaway (PProxyViaLoop7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
