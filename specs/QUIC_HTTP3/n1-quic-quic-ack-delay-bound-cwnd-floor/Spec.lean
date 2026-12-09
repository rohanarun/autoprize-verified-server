namespace Autoprize

def PQuicAckDelayBound6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 25

def Statement : Prop :=
  ∀ cwnd : Nat, 25 ≤ PQuicAckDelayBound6OnLoss cwnd

end Autoprize
