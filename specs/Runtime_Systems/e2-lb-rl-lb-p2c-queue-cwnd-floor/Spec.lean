namespace Autoprize

def PLbP2cQueue6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 2

def Statement : Prop :=
  ∀ cwnd : Nat, 2 ≤ PLbP2cQueue6OnLoss cwnd

end Autoprize
