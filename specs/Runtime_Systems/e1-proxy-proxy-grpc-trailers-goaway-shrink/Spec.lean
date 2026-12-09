namespace Autoprize

def PProxyGrpcTrailers7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyGrpcTrailers7UpdateGoaway (PProxyGrpcTrailers7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyGrpcTrailers7UpdateGoaway (PProxyGrpcTrailers7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyGrpcTrailers7UpdateGoaway (PProxyGrpcTrailers7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
