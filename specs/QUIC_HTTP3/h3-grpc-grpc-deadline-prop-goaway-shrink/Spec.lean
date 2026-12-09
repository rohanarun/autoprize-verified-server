namespace Autoprize

def PGrpcDeadlineProp7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PGrpcDeadlineProp7UpdateGoaway (PGrpcDeadlineProp7UpdateGoaway c p1) p2 ≤ c ∧
    PGrpcDeadlineProp7UpdateGoaway (PGrpcDeadlineProp7UpdateGoaway c p1) p2 ≤ p1 ∧
    PGrpcDeadlineProp7UpdateGoaway (PGrpcDeadlineProp7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
