namespace Autoprize

def PTls13PskOnly2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PTls13PskOnly2CanSendApp ph = false

end Autoprize
