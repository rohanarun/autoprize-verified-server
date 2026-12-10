namespace Autoprize

def PO1SupplyTufRootQuorum8RenewAt (exp : Nat) : Nat := exp - 3

def Statement : Prop :=
  ∀ exp : Nat, 3 < exp → PO1SupplyTufRootQuorum8RenewAt exp < exp

end Autoprize
