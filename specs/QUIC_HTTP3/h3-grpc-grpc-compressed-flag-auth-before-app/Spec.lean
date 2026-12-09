namespace Autoprize

def PGrpcCompressedFlag2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PGrpcCompressedFlag2CanSendApp ph = false

end Autoprize
