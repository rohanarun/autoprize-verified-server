namespace Autoprize

def PH3QpackEncStream4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 8 else if st < 8 then st + 1 else 8

def Statement : Prop :=
  ∀ st : Nat, st ≤ 8 → PH3QpackEncStream4Handle st true = 8 ∧ st ≤ PH3QpackEncStream4Handle st false

end Autoprize
