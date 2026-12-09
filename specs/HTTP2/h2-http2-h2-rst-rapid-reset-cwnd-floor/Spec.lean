namespace Autoprize

def PH2RstRapidReset6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 10

def Statement : Prop :=
  ∀ cwnd : Nat, 10 ≤ PH2RstRapidReset6OnLoss cwnd

end Autoprize
