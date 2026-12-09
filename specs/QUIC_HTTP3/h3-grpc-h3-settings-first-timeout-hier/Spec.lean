namespace Autoprize

def PH3SettingsFirst8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PH3SettingsFirst8ChildBudget parent elapsed cap ≤ parent ∧
    PH3SettingsFirst8ChildBudget parent elapsed cap ≤ cap

end Autoprize
