namespace Autoprize

def PGrpcStatusCodeMap7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PGrpcStatusCodeMap7UpdateGoaway (PGrpcStatusCodeMap7UpdateGoaway c p1) p2 ≤ c ∧
    PGrpcStatusCodeMap7UpdateGoaway (PGrpcStatusCodeMap7UpdateGoaway c p1) p2 ≤ p1 ∧
    PGrpcStatusCodeMap7UpdateGoaway (PGrpcStatusCodeMap7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
