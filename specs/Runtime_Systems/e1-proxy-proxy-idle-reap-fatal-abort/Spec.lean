namespace Autoprize

def PProxyIdleReap4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 12 else if st < 12 then st + 1 else 12

def Statement : Prop :=
  ∀ st : Nat, st ≤ 12 → PProxyIdleReap4Handle st true = 12 ∧ st ≤ PProxyIdleReap4Handle st false

end Autoprize
