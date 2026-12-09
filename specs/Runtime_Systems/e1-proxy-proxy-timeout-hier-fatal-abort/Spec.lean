namespace Autoprize

def PProxyTimeoutHier4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 12 else if st < 12 then st + 1 else 12

def Statement : Prop :=
  ∀ st : Nat, st ≤ 12 → PProxyTimeoutHier4Handle st true = 12 ∧ st ≤ PProxyTimeoutHier4Handle st false

end Autoprize
