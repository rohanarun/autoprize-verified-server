namespace Autoprize

def PProxyRetryIdemp2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyRetryIdemp2CanSendApp ph = false

end Autoprize
