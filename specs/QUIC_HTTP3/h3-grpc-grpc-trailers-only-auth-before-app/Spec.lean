namespace Autoprize

def PGrpcTrailersOnly2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PGrpcTrailersOnly2CanSendApp ph = false

end Autoprize
