namespace Autoprize

def PProxyBodyLimit2CanSendApp (phase : Nat) : Bool := decide (4 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 4 → PProxyBodyLimit2CanSendApp ph = false

end Autoprize
