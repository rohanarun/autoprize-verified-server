namespace Autoprize

def PO1SupplySecretLeaseTtl3Approved (sigs : Nat) : Bool := decide (1 ≤ sigs)

def Statement : Prop :=
  ∀ s : Nat, s < 1 → PO1SupplySecretLeaseTtl3Approved s = false

end Autoprize
