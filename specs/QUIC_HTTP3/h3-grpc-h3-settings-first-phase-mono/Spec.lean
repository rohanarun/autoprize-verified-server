namespace Autoprize

def PH3SettingsFirst0Step (st : Nat) : Nat := if st < 6 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PH3SettingsFirst0Step st ∧ (st ≤ 6 → PH3SettingsFirst0Step st ≤ 6)

end Autoprize
