namespace Autoprize

def PH3GoawayIdDec2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PH3GoawayIdDec2CanSendApp ph = false

end Autoprize
