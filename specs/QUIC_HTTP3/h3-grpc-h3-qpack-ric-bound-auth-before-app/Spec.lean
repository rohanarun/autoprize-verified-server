namespace Autoprize

def PH3QpackRicBound2CanSendApp (phase : Nat) : Bool := decide (4 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 4 → PH3QpackRicBound2CanSendApp ph = false

end Autoprize
