namespace Autoprize

def PTls13MtlsClientauth4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 9 else if st < 9 then st + 1 else 9

def Statement : Prop :=
  ∀ st : Nat, st ≤ 9 → PTls13MtlsClientauth4Handle st true = 9 ∧ st ≤ PTls13MtlsClientauth4Handle st false

end Autoprize
