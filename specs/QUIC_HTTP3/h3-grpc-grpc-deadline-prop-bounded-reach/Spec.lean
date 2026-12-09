namespace Autoprize

def PGrpcDeadlineProp3Step (st : Nat) : Nat := if st < 10 then st + 1 else 10

def PGrpcDeadlineProp3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PGrpcDeadlineProp3Run n (PGrpcDeadlineProp3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 10 → PGrpcDeadlineProp3Run n s = min (s + n) 10

end Autoprize
