namespace Autoprize

def PWsControlNoFrag4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 5 else if st < 5 then st + 1 else 5

def Statement : Prop :=
  ∀ st : Nat, st ≤ 5 → PWsControlNoFrag4Handle st true = 5 ∧ st ≤ PWsControlNoFrag4Handle st false

end Autoprize
