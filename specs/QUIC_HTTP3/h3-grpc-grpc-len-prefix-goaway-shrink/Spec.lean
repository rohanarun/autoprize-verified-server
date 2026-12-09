namespace Autoprize

def PGrpcLenPrefix7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PGrpcLenPrefix7UpdateGoaway (PGrpcLenPrefix7UpdateGoaway c p1) p2 ≤ c ∧
    PGrpcLenPrefix7UpdateGoaway (PGrpcLenPrefix7UpdateGoaway c p1) p2 ≤ p1 ∧
    PGrpcLenPrefix7UpdateGoaway (PGrpcLenPrefix7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
