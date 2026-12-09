namespace Autoprize

def PH3SettingsFirst1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PH3SettingsFirst1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3SettingsFirst1Run n (PH3SettingsFirst1Step s)

def Statement : Prop :=
  ∀ n : Nat, PH3SettingsFirst1Run n 6 = 6

end Autoprize
