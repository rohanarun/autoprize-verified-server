namespace Autoprize

def PQuicMaxData6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 4096

def Statement : Prop :=
  ∀ cwnd : Nat, 4096 ≤ PQuicMaxData6OnLoss cwnd

end Autoprize
