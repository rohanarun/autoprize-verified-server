namespace Autoprize

def PGrpcTrailersOnly5NextId (id : Nat) : Nat := id + 2

def PGrpcTrailersOnly5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PGrpcTrailersOnly5AllocN n (PGrpcTrailersOnly5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PGrpcTrailersOnly5AllocN n id = id + 2 * n ∧ PGrpcTrailersOnly5AllocN n id % 2 = id % 2

end Autoprize
