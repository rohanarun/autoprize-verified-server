namespace Autoprize

def PRlPriorityShed6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 10

def Statement : Prop :=
  ∀ cwnd : Nat, 10 ≤ PRlPriorityShed6OnLoss cwnd

end Autoprize
