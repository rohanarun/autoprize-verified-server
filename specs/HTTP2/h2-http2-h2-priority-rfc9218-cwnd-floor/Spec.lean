namespace Autoprize

def PH2PriorityRfc92186OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 1

def Statement : Prop :=
  ∀ cwnd : Nat, 1 ≤ PH2PriorityRfc92186OnLoss cwnd

end Autoprize
