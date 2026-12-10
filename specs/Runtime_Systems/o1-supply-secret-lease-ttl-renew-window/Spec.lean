namespace Autoprize

def PO1SupplySecretLeaseTtl8RenewAt (exp : Nat) : Nat := exp - 1

def Statement : Prop :=
  ∀ exp : Nat, 1 < exp → PO1SupplySecretLeaseTtl8RenewAt exp < exp

end Autoprize
