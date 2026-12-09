namespace Autoprize

def PQuicMaxStreamData6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 2048

def Statement : Prop :=
  ∀ cwnd : Nat, 2048 ≤ PQuicMaxStreamData6OnLoss cwnd

end Autoprize
