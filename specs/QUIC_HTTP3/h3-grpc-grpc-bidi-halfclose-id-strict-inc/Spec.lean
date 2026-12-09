namespace Autoprize

def PGrpcBidiHalfclose5NextId (id : Nat) : Nat := id + 2

def PGrpcBidiHalfclose5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PGrpcBidiHalfclose5AllocN n (PGrpcBidiHalfclose5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PGrpcBidiHalfclose5AllocN n id = id + 2 * n ∧ PGrpcBidiHalfclose5AllocN n id % 2 = id % 2

end Autoprize
