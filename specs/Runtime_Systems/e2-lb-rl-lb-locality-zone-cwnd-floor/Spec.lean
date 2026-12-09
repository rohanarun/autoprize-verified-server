namespace Autoprize

def PLbLocalityZone6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 10

def Statement : Prop :=
  ∀ cwnd : Nat, 10 ≤ PLbLocalityZone6OnLoss cwnd

end Autoprize
