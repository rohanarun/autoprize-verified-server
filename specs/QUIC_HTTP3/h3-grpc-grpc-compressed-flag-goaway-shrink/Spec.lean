namespace Autoprize

def PGrpcCompressedFlag7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PGrpcCompressedFlag7UpdateGoaway (PGrpcCompressedFlag7UpdateGoaway c p1) p2 ≤ c ∧
    PGrpcCompressedFlag7UpdateGoaway (PGrpcCompressedFlag7UpdateGoaway c p1) p2 ≤ p1 ∧
    PGrpcCompressedFlag7UpdateGoaway (PGrpcCompressedFlag7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
