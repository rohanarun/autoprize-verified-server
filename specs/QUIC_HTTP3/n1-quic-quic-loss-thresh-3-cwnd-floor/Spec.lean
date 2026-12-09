namespace Autoprize

def PQuicLossThresh36OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 3

def Statement : Prop :=
  ∀ cwnd : Nat, 3 ≤ PQuicLossThresh36OnLoss cwnd

end Autoprize
