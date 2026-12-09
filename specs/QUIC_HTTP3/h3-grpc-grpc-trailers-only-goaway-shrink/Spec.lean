namespace Autoprize

def PGrpcTrailersOnly7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PGrpcTrailersOnly7UpdateGoaway (PGrpcTrailersOnly7UpdateGoaway c p1) p2 ≤ c ∧
    PGrpcTrailersOnly7UpdateGoaway (PGrpcTrailersOnly7UpdateGoaway c p1) p2 ≤ p1 ∧
    PGrpcTrailersOnly7UpdateGoaway (PGrpcTrailersOnly7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
