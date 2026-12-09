namespace Autoprize

def PQuicPnSpaceSep6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 1

def Statement : Prop :=
  ∀ cwnd : Nat, 1 ≤ PQuicPnSpaceSep6OnLoss cwnd

end Autoprize
