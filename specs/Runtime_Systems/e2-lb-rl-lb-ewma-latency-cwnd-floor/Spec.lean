namespace Autoprize

def PLbEwmaLatency6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 10

def Statement : Prop :=
  ∀ cwnd : Nat, 10 ≤ PLbEwmaLatency6OnLoss cwnd

end Autoprize
