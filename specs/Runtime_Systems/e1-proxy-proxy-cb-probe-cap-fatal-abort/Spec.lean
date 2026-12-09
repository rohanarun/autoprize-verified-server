namespace Autoprize

def PProxyCbProbeCap4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 6 else if st < 6 then st + 1 else 6

def Statement : Prop :=
  ∀ st : Nat, st ≤ 6 → PProxyCbProbeCap4Handle st true = 6 ∧ st ≤ PProxyCbProbeCap4Handle st false

end Autoprize
