namespace Autoprize

def PProxyTimeoutHier7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyTimeoutHier7UpdateGoaway (PProxyTimeoutHier7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyTimeoutHier7UpdateGoaway (PProxyTimeoutHier7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyTimeoutHier7UpdateGoaway (PProxyTimeoutHier7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
