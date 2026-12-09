namespace Autoprize

def PGrpcLenPrefix2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PGrpcLenPrefix2CanSendApp ph = false

end Autoprize
