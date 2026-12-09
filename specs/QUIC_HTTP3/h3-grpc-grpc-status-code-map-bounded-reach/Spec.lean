namespace Autoprize

def PGrpcStatusCodeMap3Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PGrpcStatusCodeMap3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PGrpcStatusCodeMap3Run n (PGrpcStatusCodeMap3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 8 → PGrpcStatusCodeMap3Run n s = min (s + n) 8

end Autoprize
