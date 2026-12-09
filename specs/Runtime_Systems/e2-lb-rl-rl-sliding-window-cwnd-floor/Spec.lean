namespace Autoprize

def PRlSlidingWindow6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 60

def Statement : Prop :=
  ∀ cwnd : Nat, 60 ≤ PRlSlidingWindow6OnLoss cwnd

end Autoprize
