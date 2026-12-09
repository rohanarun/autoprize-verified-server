namespace Autoprize

def PH2ConnWindow6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 16384

def Statement : Prop :=
  ∀ cwnd : Nat, 16384 ≤ PH2ConnWindow6OnLoss cwnd

end Autoprize
