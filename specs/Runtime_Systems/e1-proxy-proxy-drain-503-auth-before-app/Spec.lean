namespace Autoprize

def PProxyDrain5032CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyDrain5032CanSendApp ph = false

end Autoprize
