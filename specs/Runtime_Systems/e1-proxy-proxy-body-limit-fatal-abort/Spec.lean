namespace Autoprize

def PProxyBodyLimit4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 16 else if st < 16 then st + 1 else 16

def Statement : Prop :=
  ∀ st : Nat, st ≤ 16 → PProxyBodyLimit4Handle st true = 16 ∧ st ≤ PProxyBodyLimit4Handle st false

end Autoprize
