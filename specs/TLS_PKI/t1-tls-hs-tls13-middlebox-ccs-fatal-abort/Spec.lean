namespace Autoprize

def PTls13MiddleboxCcs4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 6 else if st < 6 then st + 1 else 6

def Statement : Prop :=
  ∀ st : Nat, st ≤ 6 → PTls13MiddleboxCcs4Handle st true = 6 ∧ st ≤ PTls13MiddleboxCcs4Handle st false

end Autoprize
