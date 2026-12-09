namespace Autoprize

def PH3SettingsFirst7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PH3SettingsFirst7UpdateGoaway (PH3SettingsFirst7UpdateGoaway c p1) p2 ≤ c ∧
    PH3SettingsFirst7UpdateGoaway (PH3SettingsFirst7UpdateGoaway c p1) p2 ≤ p1 ∧
    PH3SettingsFirst7UpdateGoaway (PH3SettingsFirst7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
