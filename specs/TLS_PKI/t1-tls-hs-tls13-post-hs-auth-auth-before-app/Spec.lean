namespace Autoprize

def PTls13PostHsAuth2CanSendApp (phase : Nat) : Bool := decide (4 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 4 → PTls13PostHsAuth2CanSendApp ph = false

end Autoprize
