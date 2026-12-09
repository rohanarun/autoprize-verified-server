namespace Autoprize

def PGrpcLenPrefix3Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PGrpcLenPrefix3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PGrpcLenPrefix3Run n (PGrpcLenPrefix3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 8 → PGrpcLenPrefix3Run n s = min (s + n) 8

end Autoprize
