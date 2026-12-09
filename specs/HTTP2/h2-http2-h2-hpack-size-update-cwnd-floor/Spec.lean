namespace Autoprize

def PH2HpackSizeUpdate6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 64

def Statement : Prop :=
  ∀ cwnd : Nat, 64 ≤ PH2HpackSizeUpdate6OnLoss cwnd

end Autoprize
