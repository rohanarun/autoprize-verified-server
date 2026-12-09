namespace Autoprize

def PRlDrrDeficit6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 256

def Statement : Prop :=
  ∀ cwnd : Nat, 256 ≤ PRlDrrDeficit6OnLoss cwnd

end Autoprize
