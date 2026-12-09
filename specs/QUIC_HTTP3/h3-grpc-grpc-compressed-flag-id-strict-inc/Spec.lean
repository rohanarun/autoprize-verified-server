namespace Autoprize

def PGrpcCompressedFlag5NextId (id : Nat) : Nat := id + 2

def PGrpcCompressedFlag5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PGrpcCompressedFlag5AllocN n (PGrpcCompressedFlag5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PGrpcCompressedFlag5AllocN n id = id + 2 * n ∧ PGrpcCompressedFlag5AllocN n id % 2 = id % 2

end Autoprize
