namespace Autoprize

def PGrpcBidiHalfclose7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PGrpcBidiHalfclose7UpdateGoaway (PGrpcBidiHalfclose7UpdateGoaway c p1) p2 ≤ c ∧
    PGrpcBidiHalfclose7UpdateGoaway (PGrpcBidiHalfclose7UpdateGoaway c p1) p2 ≤ p1 ∧
    PGrpcBidiHalfclose7UpdateGoaway (PGrpcBidiHalfclose7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
