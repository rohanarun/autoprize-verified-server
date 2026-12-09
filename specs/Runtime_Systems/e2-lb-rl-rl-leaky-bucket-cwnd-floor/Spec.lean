namespace Autoprize

def PRlLeakyBucket6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 50

def Statement : Prop :=
  ∀ cwnd : Nat, 50 ≤ PRlLeakyBucket6OnLoss cwnd

end Autoprize
