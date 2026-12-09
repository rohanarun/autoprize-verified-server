namespace Autoprize

def PQuicStatelessReset6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 16

def Statement : Prop :=
  ∀ cwnd : Nat, 16 ≤ PQuicStatelessReset6OnLoss cwnd

end Autoprize
