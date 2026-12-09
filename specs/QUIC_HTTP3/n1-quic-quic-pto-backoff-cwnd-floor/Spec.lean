namespace Autoprize

def PQuicPtoBackoff6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 100

def Statement : Prop :=
  ∀ cwnd : Nat, 100 ≤ PQuicPtoBackoff6OnLoss cwnd

end Autoprize
