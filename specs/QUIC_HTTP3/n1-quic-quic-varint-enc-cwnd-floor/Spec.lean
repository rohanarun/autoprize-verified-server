namespace Autoprize

def PQuicVarintEnc6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 64

def Statement : Prop :=
  ∀ cwnd : Nat, 64 ≤ PQuicVarintEnc6OnLoss cwnd

end Autoprize
