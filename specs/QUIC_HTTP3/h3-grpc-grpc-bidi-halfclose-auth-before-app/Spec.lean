namespace Autoprize

def PGrpcBidiHalfclose2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PGrpcBidiHalfclose2CanSendApp ph = false

end Autoprize
