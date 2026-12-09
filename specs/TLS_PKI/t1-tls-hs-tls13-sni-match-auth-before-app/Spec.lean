namespace Autoprize

def PTls13SniMatch2CanSendApp (phase : Nat) : Bool := decide (4 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 4 → PTls13SniMatch2CanSendApp ph = false

end Autoprize
