namespace Autoprize

def PProxyHopStrip2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyHopStrip2CanSendApp ph = false

end Autoprize
