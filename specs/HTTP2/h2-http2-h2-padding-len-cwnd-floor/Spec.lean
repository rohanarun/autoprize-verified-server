namespace Autoprize

def PH2PaddingLen6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 16

def Statement : Prop :=
  ∀ cwnd : Nat, 16 ≤ PH2PaddingLen6OnLoss cwnd

end Autoprize
