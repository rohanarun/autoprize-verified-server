namespace Autoprize

def PO1SupplyDualKeyOverlap3Approved (sigs : Nat) : Bool := decide (1 ≤ sigs)

def Statement : Prop :=
  ∀ s : Nat, s < 1 → PO1SupplyDualKeyOverlap3Approved s = false

end Autoprize
