namespace Autoprize

def PGrpcBidiHalfclose1Step (st : Nat) : Nat := if st < 7 then st + 1 else 7

def PGrpcBidiHalfclose1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PGrpcBidiHalfclose1Run n (PGrpcBidiHalfclose1Step s)

def Statement : Prop :=
  ∀ n : Nat, PGrpcBidiHalfclose1Run n 7 = 7

end Autoprize
