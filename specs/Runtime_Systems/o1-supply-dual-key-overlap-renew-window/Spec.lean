namespace Autoprize

def PO1SupplyDualKeyOverlap8RenewAt (exp : Nat) : Nat := exp - 1

def Statement : Prop :=
  ∀ exp : Nat, 1 < exp → PO1SupplyDualKeyOverlap8RenewAt exp < exp

end Autoprize
