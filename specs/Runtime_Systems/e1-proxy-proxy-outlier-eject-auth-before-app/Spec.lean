namespace Autoprize

def PProxyOutlierEject2CanSendApp (phase : Nat) : Bool := decide (4 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 4 → PProxyOutlierEject2CanSendApp ph = false

end Autoprize
