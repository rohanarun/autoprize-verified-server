namespace Autoprize

def PLbLeastReq6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 1

def Statement : Prop :=
  ∀ cwnd : Nat, 1 ≤ PLbLeastReq6OnLoss cwnd

end Autoprize
