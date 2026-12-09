namespace Autoprize

def PRlFixedWindow6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 60

def Statement : Prop :=
  ∀ cwnd : Nat, 60 ≤ PRlFixedWindow6OnLoss cwnd

end Autoprize
