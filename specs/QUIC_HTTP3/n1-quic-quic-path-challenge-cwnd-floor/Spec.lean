namespace Autoprize

def PQuicPathChallenge6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 1

def Statement : Prop :=
  ∀ cwnd : Nat, 1 ≤ PQuicPathChallenge6OnLoss cwnd

end Autoprize
