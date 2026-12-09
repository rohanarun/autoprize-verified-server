namespace Autoprize

def PProxyShadowIso2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyShadowIso2CanSendApp ph = false

end Autoprize
