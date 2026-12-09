namespace Autoprize

def PQuicBbrPacing6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 1200

def Statement : Prop :=
  ∀ cwnd : Nat, 1200 ≤ PQuicBbrPacing6OnLoss cwnd

end Autoprize
