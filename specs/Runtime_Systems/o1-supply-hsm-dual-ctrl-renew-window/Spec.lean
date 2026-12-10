namespace Autoprize

def PO1SupplyHsmDualCtrl8RenewAt (exp : Nat) : Nat := exp - 2

def Statement : Prop :=
  ∀ exp : Nat, 2 < exp → PO1SupplyHsmDualCtrl8RenewAt exp < exp

end Autoprize
