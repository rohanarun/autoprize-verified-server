namespace Autoprize

def PTls13MtlsClientauth2CanSendApp (phase : Nat) : Bool := decide (5 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 5 → PTls13MtlsClientauth2CanSendApp ph = false

end Autoprize
