namespace Autoprize

def PGrpcDeadlineProp0Step (st : Nat) : Nat := if st < 10 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PGrpcDeadlineProp0Step st ∧ (st ≤ 10 → PGrpcDeadlineProp0Step st ≤ 10)

end Autoprize
