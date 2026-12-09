namespace Autoprize

def PQuicCryptoOffset6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 512

def Statement : Prop :=
  ∀ cwnd : Nat, 512 ≤ PQuicCryptoOffset6OnLoss cwnd

end Autoprize
