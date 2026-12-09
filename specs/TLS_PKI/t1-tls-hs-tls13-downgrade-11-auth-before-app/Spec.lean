namespace Autoprize

def PTls13Downgrade112CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PTls13Downgrade112CanSendApp ph = false

end Autoprize
