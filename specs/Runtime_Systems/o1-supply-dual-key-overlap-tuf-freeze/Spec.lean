namespace Autoprize

def PO1SupplyDualKeyOverlap2NotExpired (now exp : Nat) : Bool := decide (now ≤ exp)

def Statement : Prop :=
  ∀ now exp : Nat, exp < now → PO1SupplyDualKeyOverlap2NotExpired now exp = false

end Autoprize
