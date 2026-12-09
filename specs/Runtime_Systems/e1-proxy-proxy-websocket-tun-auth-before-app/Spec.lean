namespace Autoprize

def PProxyWebsocketTun2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyWebsocketTun2CanSendApp ph = false

end Autoprize
