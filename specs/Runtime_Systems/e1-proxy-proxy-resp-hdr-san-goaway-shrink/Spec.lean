namespace Autoprize

def PProxyRespHdrSan7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyRespHdrSan7UpdateGoaway (PProxyRespHdrSan7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyRespHdrSan7UpdateGoaway (PProxyRespHdrSan7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyRespHdrSan7UpdateGoaway (PProxyRespHdrSan7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
