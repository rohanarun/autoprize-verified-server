namespace Autoprize

def PGrpcStatusCodeMap1Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PGrpcStatusCodeMap1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PGrpcStatusCodeMap1Run n (PGrpcStatusCodeMap1Step s)

def Statement : Prop :=
  ∀ n : Nat, PGrpcStatusCodeMap1Run n 8 = 8

end Autoprize
