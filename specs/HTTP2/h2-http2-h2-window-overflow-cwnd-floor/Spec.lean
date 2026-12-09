namespace Autoprize

def PH2WindowOverflow6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 65535

def Statement : Prop :=
  ∀ cwnd : Nat, 65535 ≤ PH2WindowOverflow6OnLoss cwnd

end Autoprize
