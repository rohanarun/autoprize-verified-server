namespace Autoprize

def PQuicMaxStreams6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 4

def Statement : Prop :=
  ∀ cwnd : Nat, 4 ≤ PQuicMaxStreams6OnLoss cwnd

end Autoprize
