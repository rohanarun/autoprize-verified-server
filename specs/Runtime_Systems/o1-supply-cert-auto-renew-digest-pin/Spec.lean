namespace Autoprize

def PO1SupplyCertAutoRenew0Verify (actual pinned : Nat) : Bool := decide (actual = pinned)

def Statement : Prop :=
  ∀ a p : Nat, a ≠ p → PO1SupplyCertAutoRenew0Verify a p = false

end Autoprize
