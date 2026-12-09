namespace Autoprize

def PProxyCbTriState2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyCbTriState2CanSendApp ph = false

end Autoprize
