namespace Autoprize

def PRlGlobalSync6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 250

def Statement : Prop :=
  ∀ cwnd : Nat, 250 ≤ PRlGlobalSync6OnLoss cwnd

end Autoprize
