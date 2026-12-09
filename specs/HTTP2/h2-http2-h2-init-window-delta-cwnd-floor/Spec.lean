namespace Autoprize

def PH2InitWindowDelta6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 8192

def Statement : Prop :=
  ∀ cwnd : Nat, 8192 ≤ PH2InitWindowDelta6OnLoss cwnd

end Autoprize
