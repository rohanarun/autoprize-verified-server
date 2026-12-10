namespace Autoprize

def PO1SupplySshCaShortttl8RenewAt (exp : Nat) : Nat := exp - 60

def Statement : Prop :=
  ∀ exp : Nat, 60 < exp → PO1SupplySshCaShortttl8RenewAt exp < exp

end Autoprize
