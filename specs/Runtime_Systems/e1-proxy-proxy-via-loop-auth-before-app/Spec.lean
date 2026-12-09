namespace Autoprize

def PProxyViaLoop2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyViaLoop2CanSendApp ph = false

end Autoprize
