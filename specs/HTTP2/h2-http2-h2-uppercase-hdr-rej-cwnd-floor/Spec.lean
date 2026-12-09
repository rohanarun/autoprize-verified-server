namespace Autoprize

def PH2UppercaseHdrRej6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 1

def Statement : Prop :=
  ∀ cwnd : Nat, 1 ≤ PH2UppercaseHdrRej6OnLoss cwnd

end Autoprize
