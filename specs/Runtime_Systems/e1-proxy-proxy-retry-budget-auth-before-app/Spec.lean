namespace Autoprize

def PProxyRetryBudget2CanSendApp (phase : Nat) : Bool := decide (4 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 4 → PProxyRetryBudget2CanSendApp ph = false

end Autoprize
