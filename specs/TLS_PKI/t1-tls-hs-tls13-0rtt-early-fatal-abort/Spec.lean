namespace Autoprize

def PTls130rttEarly4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 8 else if st < 8 then st + 1 else 8

def Statement : Prop :=
  ∀ st : Nat, st ≤ 8 → PTls130rttEarly4Handle st true = 8 ∧ st ≤ PTls130rttEarly4Handle st false

end Autoprize
