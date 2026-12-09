namespace Autoprize

def PTls13Downgrade122CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PTls13Downgrade122CanSendApp ph = false

end Autoprize
