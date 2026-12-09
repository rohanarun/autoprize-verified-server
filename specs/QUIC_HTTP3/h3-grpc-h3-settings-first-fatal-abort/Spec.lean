namespace Autoprize

def PH3SettingsFirst4Handle (st : Nat) (isFatal : Bool) : Nat :=
  if isFatal then 6 else if st < 6 then st + 1 else 6

def Statement : Prop :=
  ∀ st : Nat, st ≤ 6 → PH3SettingsFirst4Handle st true = 6 ∧ st ≤ PH3SettingsFirst4Handle st false

end Autoprize
