namespace Autoprize

def PH2GoawayLastid6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 1

def Statement : Prop :=
  ∀ cwnd : Nat, 1 ≤ PH2GoawayLastid6OnLoss cwnd

end Autoprize
