namespace Autoprize

def PGrpcTrailersOnly0Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PGrpcTrailersOnly0Step st ∧ (st ≤ 6 → PGrpcTrailersOnly0Step st ≤ 6)

end Autoprize
