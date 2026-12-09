namespace Autoprize

def PProxyXffTrust2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyXffTrust2CanSendApp ph = false

end Autoprize
