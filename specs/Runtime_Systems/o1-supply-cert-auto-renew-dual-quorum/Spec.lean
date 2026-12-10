namespace Autoprize

def PO1SupplyCertAutoRenew3Approved (sigs : Nat) : Bool := decide (7 ≤ sigs)

def Statement : Prop :=
  ∀ s : Nat, s < 7 → PO1SupplyCertAutoRenew3Approved s = false

end Autoprize
