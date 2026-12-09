namespace Autoprize

def PProxyConnPoolCap2CanSendApp (phase : Nat) : Bool := decide (4 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 4 → PProxyConnPoolCap2CanSendApp ph = false

end Autoprize
