namespace Autoprize

def PGrpcTrailersOnly1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PGrpcTrailersOnly1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PGrpcTrailersOnly1Run n (PGrpcTrailersOnly1Step s)

def Statement : Prop :=
  ∀ n : Nat, PGrpcTrailersOnly1Run n 6 = 6

end Autoprize
