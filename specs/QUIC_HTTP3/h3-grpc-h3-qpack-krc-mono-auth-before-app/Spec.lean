namespace Autoprize

def PH3QpackKrcMono2CanSendApp (phase : Nat) : Bool := decide (4 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 4 → PH3QpackKrcMono2CanSendApp ph = false

end Autoprize
