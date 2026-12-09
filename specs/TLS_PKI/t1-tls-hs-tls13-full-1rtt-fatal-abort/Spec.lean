namespace Autoprize

def PTls13Full1rtt4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 7 else if st < 7 then st + 1 else 7

def Statement : Prop :=
  ∀ st : Nat, st ≤ 7 → PTls13Full1rtt4Handle st true = 7 ∧ st ≤ PTls13Full1rtt4Handle st false

end Autoprize
