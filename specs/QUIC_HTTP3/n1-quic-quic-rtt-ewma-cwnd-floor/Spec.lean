namespace Autoprize

def PQuicRttEwma6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 50

def Statement : Prop :=
  ∀ cwnd : Nat, 50 ≤ PQuicRttEwma6OnLoss cwnd

end Autoprize
