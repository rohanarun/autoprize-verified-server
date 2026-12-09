namespace Autoprize

def PTls13Full1rtt2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PTls13Full1rtt2CanSendApp ph = false

end Autoprize
