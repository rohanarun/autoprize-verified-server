namespace Autoprize

def PGrpcLenPrefix5NextId (id : Nat) : Nat := id + 2

def PGrpcLenPrefix5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PGrpcLenPrefix5AllocN n (PGrpcLenPrefix5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PGrpcLenPrefix5AllocN n id = id + 2 * n ∧ PGrpcLenPrefix5AllocN n id % 2 = id % 2

end Autoprize
