namespace Autoprize

def PGrpcStatusCodeMap4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 8 else if st < 8 then st + 1 else 8

def Statement : Prop :=
  ∀ st : Nat, st ≤ 8 → PGrpcStatusCodeMap4Handle st true = 8 ∧ st ≤ PGrpcStatusCodeMap4Handle st false

end Autoprize
