namespace Autoprize

def PWsCloseHandshake2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PWsCloseHandshake2CanSendApp ph = false

end Autoprize
