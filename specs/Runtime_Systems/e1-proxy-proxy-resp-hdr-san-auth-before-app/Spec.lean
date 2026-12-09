namespace Autoprize

def PProxyRespHdrSan2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyRespHdrSan2CanSendApp ph = false

end Autoprize
