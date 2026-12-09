namespace Autoprize

def PLbWrrSmooth6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 5

def Statement : Prop :=
  ∀ cwnd : Nat, 5 ≤ PLbWrrSmooth6OnLoss cwnd

end Autoprize
