namespace Autoprize

def PProxyCbTriState4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 6 else if st < 6 then st + 1 else 6

def Statement : Prop :=
  ∀ st : Nat, st ≤ 6 → PProxyCbTriState4Handle st true = 6 ∧ st ≤ PProxyCbTriState4Handle st false

end Autoprize
