namespace Autoprize

def PGrpcDeadlineProp4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 10 else if st < 10 then st + 1 else 10

def Statement : Prop :=
  ∀ st : Nat, st ≤ 10 → PGrpcDeadlineProp4Handle st true = 10 ∧ st ≤ PGrpcDeadlineProp4Handle st false

end Autoprize
