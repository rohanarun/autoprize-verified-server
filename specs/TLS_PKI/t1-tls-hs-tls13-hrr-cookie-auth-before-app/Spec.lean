namespace Autoprize

def PTls13HrrCookie2CanSendApp (phase : Nat) : Bool := decide (4 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 4 → PTls13HrrCookie2CanSendApp ph = false

end Autoprize
