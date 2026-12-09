namespace Autoprize

def PH2PseudoHeaderOrd6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 4

def Statement : Prop :=
  ∀ cwnd : Nat, 4 ≤ PH2PseudoHeaderOrd6OnLoss cwnd

end Autoprize
