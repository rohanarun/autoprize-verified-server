namespace Autoprize

def PH3QpackBlockedCap2CanSendApp (phase : Nat) : Bool := decide (4 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 4 → PH3QpackBlockedCap2CanSendApp ph = false

end Autoprize
