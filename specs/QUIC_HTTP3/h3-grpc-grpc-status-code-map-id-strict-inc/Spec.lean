namespace Autoprize

def PGrpcStatusCodeMap5NextId (id : Nat) : Nat := id + 2

def PGrpcStatusCodeMap5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PGrpcStatusCodeMap5AllocN n (PGrpcStatusCodeMap5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PGrpcStatusCodeMap5AllocN n id = id + 2 * n ∧ PGrpcStatusCodeMap5AllocN n id % 2 = id % 2

end Autoprize
