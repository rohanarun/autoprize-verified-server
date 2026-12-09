namespace Autoprize

def PGrpcBidiHalfclose0Step (st : Nat) : Nat := if st < 7 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PGrpcBidiHalfclose0Step st ∧ (st ≤ 7 → PGrpcBidiHalfclose0Step st ≤ 7)

end Autoprize
