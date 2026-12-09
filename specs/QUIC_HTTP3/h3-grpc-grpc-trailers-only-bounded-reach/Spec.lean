namespace Autoprize

def PGrpcTrailersOnly3Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PGrpcTrailersOnly3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PGrpcTrailersOnly3Run n (PGrpcTrailersOnly3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 6 → PGrpcTrailersOnly3Run n s = min (s + n) 6

end Autoprize
