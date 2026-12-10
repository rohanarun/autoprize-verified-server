namespace Autoprize

def PO1SupplyReproBuildEq8RenewAt (exp : Nat) : Nat := exp - 1

def Statement : Prop :=
  ∀ exp : Nat, 1 < exp → PO1SupplyReproBuildEq8RenewAt exp < exp

end Autoprize
