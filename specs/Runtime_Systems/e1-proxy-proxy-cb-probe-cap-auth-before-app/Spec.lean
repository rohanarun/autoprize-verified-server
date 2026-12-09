namespace Autoprize

def PProxyCbProbeCap2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyCbProbeCap2CanSendApp ph = false

end Autoprize
