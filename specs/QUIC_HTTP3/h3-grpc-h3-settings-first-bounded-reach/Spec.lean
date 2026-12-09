namespace Autoprize

def PH3SettingsFirst3Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PH3SettingsFirst3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3SettingsFirst3Run n (PH3SettingsFirst3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 6 → PH3SettingsFirst3Run n s = min (s + n) 6

end Autoprize
