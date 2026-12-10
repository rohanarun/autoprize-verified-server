namespace Autoprize

def PO1SupplySshCaShortttl2NotExpired (now exp : Nat) : Bool := decide (now ≤ exp)

def Statement : Prop :=
  ∀ now exp : Nat, exp < now → PO1SupplySshCaShortttl2NotExpired now exp = false

end Autoprize
