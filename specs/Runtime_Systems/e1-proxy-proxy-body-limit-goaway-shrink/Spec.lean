namespace Autoprize

def PProxyBodyLimit7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyBodyLimit7UpdateGoaway (PProxyBodyLimit7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyBodyLimit7UpdateGoaway (PProxyBodyLimit7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyBodyLimit7UpdateGoaway (PProxyBodyLimit7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
