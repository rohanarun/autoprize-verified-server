namespace Autoprize

def PWsCloseHandshake4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 5 else if st < 5 then st + 1 else 5

def Statement : Prop :=
  ∀ st : Nat, st ≤ 5 → PWsCloseHandshake4Handle st true = 5 ∧ st ≤ PWsCloseHandshake4Handle st false

end Autoprize
