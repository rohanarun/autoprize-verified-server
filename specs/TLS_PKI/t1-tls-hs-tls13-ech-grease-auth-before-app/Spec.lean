namespace Autoprize

def PTls13EchGrease2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PTls13EchGrease2CanSendApp ph = false

end Autoprize
