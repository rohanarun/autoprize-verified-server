namespace Autoprize

def PQuicCidRetire6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 1

def Statement : Prop :=
  ∀ cwnd : Nat, 1 ≤ PQuicCidRetire6OnLoss cwnd

end Autoprize
