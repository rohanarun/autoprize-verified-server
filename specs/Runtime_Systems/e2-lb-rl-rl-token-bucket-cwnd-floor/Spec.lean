namespace Autoprize

def PRlTokenBucket6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 50

def Statement : Prop :=
  ∀ cwnd : Nat, 50 ≤ PRlTokenBucket6OnLoss cwnd

end Autoprize
