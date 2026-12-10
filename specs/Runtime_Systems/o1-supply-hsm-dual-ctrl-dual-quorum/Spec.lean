namespace Autoprize

def PO1SupplyHsmDualCtrl3Approved (sigs : Nat) : Bool := decide (2 ≤ sigs)

def Statement : Prop :=
  ∀ s : Nat, s < 2 → PO1SupplyHsmDualCtrl3Approved s = false

end Autoprize
