namespace Autoprize

def PTls130rttEarly2CanSendApp (phase : Nat) : Bool := decide (4 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 4 → PTls130rttEarly2CanSendApp ph = false

end Autoprize
