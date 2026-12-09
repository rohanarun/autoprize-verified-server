namespace Autoprize

def PGrpcCompressedFlag1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PGrpcCompressedFlag1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PGrpcCompressedFlag1Run n (PGrpcCompressedFlag1Step s)

def Statement : Prop :=
  ∀ n : Nat, PGrpcCompressedFlag1Run n 6 = 6

end Autoprize
