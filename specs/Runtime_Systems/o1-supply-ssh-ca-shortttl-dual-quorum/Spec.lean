namespace Autoprize

def PO1SupplySshCaShortttl3Approved (sigs : Nat) : Bool := decide (60 ≤ sigs)

def Statement : Prop :=
  ∀ s : Nat, s < 60 → PO1SupplySshCaShortttl3Approved s = false

end Autoprize
