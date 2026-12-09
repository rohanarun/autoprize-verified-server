namespace Autoprize

def PH3WebtransportSess4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 7 else if st < 7 then st + 1 else 7

def Statement : Prop :=
  ∀ st : Nat, st ≤ 7 → PH3WebtransportSess4Handle st true = 7 ∧ st ≤ PH3WebtransportSess4Handle st false

end Autoprize
