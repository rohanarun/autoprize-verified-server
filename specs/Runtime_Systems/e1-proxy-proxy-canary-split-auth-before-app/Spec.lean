namespace Autoprize

def PProxyCanarySplit2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyCanarySplit2CanSendApp ph = false

end Autoprize
