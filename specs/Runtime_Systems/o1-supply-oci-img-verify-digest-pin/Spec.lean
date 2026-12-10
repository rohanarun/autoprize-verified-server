namespace Autoprize

def PO1SupplyOciImgVerify0Verify (actual pinned : Nat) : Bool := decide (actual = pinned)

def Statement : Prop :=
  ∀ a p : Nat, a ≠ p → PO1SupplyOciImgVerify0Verify a p = false

end Autoprize
