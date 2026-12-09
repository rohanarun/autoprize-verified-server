namespace Autoprize

def PQuicKeyPhaseBit6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 1

def Statement : Prop :=
  ∀ cwnd : Nat, 1 ≤ PQuicKeyPhaseBit6OnLoss cwnd

end Autoprize
