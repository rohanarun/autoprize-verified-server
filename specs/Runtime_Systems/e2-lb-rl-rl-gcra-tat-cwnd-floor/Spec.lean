namespace Autoprize

def PRlGcraTat6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 100

def Statement : Prop :=
  ∀ cwnd : Nat, 100 ≤ PRlGcraTat6OnLoss cwnd

end Autoprize
