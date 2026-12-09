namespace Autoprize

def PLbMaglevPerm6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 64

def Statement : Prop :=
  ∀ cwnd : Nat, 64 ≤ PLbMaglevPerm6OnLoss cwnd

end Autoprize
