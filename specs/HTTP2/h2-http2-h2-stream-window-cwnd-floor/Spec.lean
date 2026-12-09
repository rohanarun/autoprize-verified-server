namespace Autoprize

def PH2StreamWindow6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 16384

def Statement : Prop :=
  ∀ cwnd : Nat, 16384 ≤ PH2StreamWindow6OnLoss cwnd

end Autoprize
