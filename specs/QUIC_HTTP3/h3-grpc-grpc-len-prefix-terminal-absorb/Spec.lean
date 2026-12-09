namespace Autoprize

def PGrpcLenPrefix1Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PGrpcLenPrefix1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PGrpcLenPrefix1Run n (PGrpcLenPrefix1Step s)

def Statement : Prop :=
  ∀ n : Nat, PGrpcLenPrefix1Run n 8 = 8

end Autoprize
