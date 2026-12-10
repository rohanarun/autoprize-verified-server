namespace Autoprize

def PO1SupplyKmsEnvelopeRot2NotExpired (now exp : Nat) : Bool := decide (now ≤ exp)

def Statement : Prop :=
  ∀ now exp : Nat, exp < now → PO1SupplyKmsEnvelopeRot2NotExpired now exp = false

end Autoprize
