namespace Autoprize

def PGrpcDeadlineProp1Step (st : Nat) : Nat := if st < 10 then st + 1 else 10

def PGrpcDeadlineProp1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PGrpcDeadlineProp1Run n (PGrpcDeadlineProp1Step s)

def Statement : Prop :=
  ∀ n : Nat, PGrpcDeadlineProp1Run n 10 = 10

end Autoprize
