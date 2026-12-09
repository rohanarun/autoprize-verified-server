namespace Autoprize

def PProxyHedgeCap2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyHedgeCap2CanSendApp ph = false

end Autoprize
