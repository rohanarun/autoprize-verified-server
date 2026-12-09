namespace Autoprize

def PGrpcDeadlineProp5NextId (id : Nat) : Nat := id + 2

def PGrpcDeadlineProp5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PGrpcDeadlineProp5AllocN n (PGrpcDeadlineProp5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PGrpcDeadlineProp5AllocN n id = id + 2 * n ∧ PGrpcDeadlineProp5AllocN n id % 2 = id % 2

end Autoprize
