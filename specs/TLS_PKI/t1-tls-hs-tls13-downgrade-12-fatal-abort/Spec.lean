namespace Autoprize

def PTls13Downgrade124Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 5 else if st < 5 then st + 1 else 5

def Statement : Prop :=
  ∀ st : Nat, st ≤ 5 → PTls13Downgrade124Handle st true = 5 ∧ st ≤ PTls13Downgrade124Handle st false

end Autoprize
