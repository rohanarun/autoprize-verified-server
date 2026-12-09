namespace Autoprize

def PH3SettingsFirst5NextId (id : Nat) : Nat := id + 2

def PH3SettingsFirst5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PH3SettingsFirst5AllocN n (PH3SettingsFirst5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PH3SettingsFirst5AllocN n id = id + 2 * n ∧ PH3SettingsFirst5AllocN n id % 2 = id % 2

end Autoprize
