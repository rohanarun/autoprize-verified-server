namespace Autoprize

def PH2StreamIdMono6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 2

def Statement : Prop :=
  ∀ cwnd : Nat, 2 ≤ PH2StreamIdMono6OnLoss cwnd

end Autoprize
