namespace Autoprize

def PQuicAntiAmp3x6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 1200

def Statement : Prop :=
  ∀ cwnd : Nat, 1200 ≤ PQuicAntiAmp3x6OnLoss cwnd

end Autoprize
