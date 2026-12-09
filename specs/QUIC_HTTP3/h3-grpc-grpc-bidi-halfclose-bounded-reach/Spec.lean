namespace Autoprize

def PGrpcBidiHalfclose3Step (st : Nat) : Nat := if st < 7 then st + 1 else 7

def PGrpcBidiHalfclose3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PGrpcBidiHalfclose3Run n (PGrpcBidiHalfclose3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 7 → PGrpcBidiHalfclose3Run n s = min (s + n) 7

end Autoprize
