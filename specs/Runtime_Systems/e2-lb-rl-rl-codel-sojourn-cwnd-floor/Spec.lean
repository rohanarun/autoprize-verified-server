namespace Autoprize

def PRlCodelSojourn6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 5

def Statement : Prop :=
  ∀ cwnd : Nat, 5 ≤ PRlCodelSojourn6OnLoss cwnd

end Autoprize
