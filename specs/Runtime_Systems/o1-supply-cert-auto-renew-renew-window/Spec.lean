namespace Autoprize

def PO1SupplyCertAutoRenew8RenewAt (exp : Nat) : Nat := exp - 7

def Statement : Prop :=
  ∀ exp : Nat, 7 < exp → PO1SupplyCertAutoRenew8RenewAt exp < exp

end Autoprize
