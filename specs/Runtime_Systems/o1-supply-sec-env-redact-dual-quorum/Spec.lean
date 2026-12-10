namespace Autoprize

def PO1SupplySecEnvRedact3Approved (sigs : Nat) : Bool := decide (1 ≤ sigs)

def Statement : Prop :=
  ∀ s : Nat, s < 1 → PO1SupplySecEnvRedact3Approved s = false

end Autoprize
