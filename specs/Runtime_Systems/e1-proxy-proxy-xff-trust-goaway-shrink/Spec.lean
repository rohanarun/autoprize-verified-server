namespace Autoprize

def PProxyXffTrust7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyXffTrust7UpdateGoaway (PProxyXffTrust7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyXffTrust7UpdateGoaway (PProxyXffTrust7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyXffTrust7UpdateGoaway (PProxyXffTrust7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
