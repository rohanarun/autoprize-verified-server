namespace Autoprize

def PH2ClDataMatch6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 1024

def Statement : Prop :=
  ∀ cwnd : Nat, 1024 ≤ PH2ClDataMatch6OnLoss cwnd

end Autoprize
