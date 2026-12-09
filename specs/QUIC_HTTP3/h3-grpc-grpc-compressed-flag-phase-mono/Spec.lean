namespace Autoprize

def PGrpcCompressedFlag0Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PGrpcCompressedFlag0Step st ∧ (st ≤ 6 → PGrpcCompressedFlag0Step st ≤ 6)

end Autoprize
