namespace Autoprize

def PO1SupplyTufRootQuorum3Approved (sigs : Nat) : Bool := decide (3 ≤ sigs)

def Statement : Prop :=
  ∀ s : Nat, s < 3 → PO1SupplyTufRootQuorum3Approved s = false

end Autoprize
