namespace Autoprize

def PRlWfqFinish6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 64

def Statement : Prop :=
  ∀ cwnd : Nat, 64 ≤ PRlWfqFinish6OnLoss cwnd

end Autoprize
