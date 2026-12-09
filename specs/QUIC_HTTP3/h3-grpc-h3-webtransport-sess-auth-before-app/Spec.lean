namespace Autoprize

def PH3WebtransportSess2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PH3WebtransportSess2CanSendApp ph = false

end Autoprize
