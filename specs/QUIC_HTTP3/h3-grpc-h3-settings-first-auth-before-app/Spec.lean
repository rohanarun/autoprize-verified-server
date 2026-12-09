namespace Autoprize

def PH3SettingsFirst2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PH3SettingsFirst2CanSendApp ph = false

end Autoprize
