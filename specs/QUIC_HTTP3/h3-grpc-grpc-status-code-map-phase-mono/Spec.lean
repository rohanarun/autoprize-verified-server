namespace Autoprize

def PGrpcStatusCodeMap0Step (st : Nat) : Nat := if st < 8 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PGrpcStatusCodeMap0Step st ∧ (st ≤ 8 → PGrpcStatusCodeMap0Step st ≤ 8)

end Autoprize
