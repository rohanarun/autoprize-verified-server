namespace Autoprize

def PGrpcCompressedFlag3Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PGrpcCompressedFlag3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PGrpcCompressedFlag3Run n (PGrpcCompressedFlag3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 6 → PGrpcCompressedFlag3Run n s = min (s + n) 6

end Autoprize
