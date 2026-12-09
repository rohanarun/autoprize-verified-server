namespace Autoprize

def PH2ContinuationAtom6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 256

def Statement : Prop :=
  ∀ cwnd : Nat, 256 ≤ PH2ContinuationAtom6OnLoss cwnd

end Autoprize
