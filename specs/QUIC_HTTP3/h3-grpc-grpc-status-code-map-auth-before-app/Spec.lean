namespace Autoprize

def PGrpcStatusCodeMap2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PGrpcStatusCodeMap2CanSendApp ph = false

end Autoprize
