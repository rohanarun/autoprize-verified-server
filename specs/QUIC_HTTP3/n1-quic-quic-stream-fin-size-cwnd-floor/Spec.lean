namespace Autoprize

def PQuicStreamFinSize6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 1024

def Statement : Prop :=
  ∀ cwnd : Nat, 1024 ≤ PQuicStreamFinSize6OnLoss cwnd

end Autoprize
