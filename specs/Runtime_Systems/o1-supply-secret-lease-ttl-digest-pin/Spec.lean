namespace Autoprize

def PO1SupplySecretLeaseTtl0Verify (actual pinned : Nat) : Bool := decide (actual = pinned)

def Statement : Prop :=
  ∀ a p : Nat, a ≠ p → PO1SupplySecretLeaseTtl0Verify a p = false

end Autoprize
